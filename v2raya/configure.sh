#!/usr/bin/env bash
set -euo pipefail

# v2rayA 无头配置脚本（交互式）
# 功能：登录/注册 → 导入订阅 → 配置 TUN 透明代理 + RoutingA 分流 → 启动核心
# 用法：sudo systemctl start v2raya 之后，执行 ./configure.sh
# 依赖：jq（sudo pacman -S jq）
# 说明：一次性初始化脚本，非幂等（重复运行会再次导入订阅）

API="http://127.0.0.1:2017/api"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULES_FILE="$SCRIPT_DIR/routingA.rules"

step() { echo -e "\n\033[1;36m==>\033[0m \033[1m$*\033[0m"; }
info() { echo -e "    $*"; }
die()  { echo -e "\033[1;31merror:\033[0m $*" >&2; exit 1; }

# ── 前置检查 ──────────────────────────────────────────────────────
step "检查环境..."
command -v jq &>/dev/null || die "缺少 jq，先安装：sudo pacman -S jq"
if ! curl -s --max-time 3 "$API/version" >/dev/null 2>&1; then
	die "v2rayA 未运行，请先：sudo systemctl enable --now v2raya"
fi
info "v2rayA 已运行"

# ── 登录 / 注册 ───────────────────────────────────────────────────
step "账号登录"
# 探测是否首次使用：访问需鉴权的 /api/touch，无账号时返回 data.first=true
IS_FIRST=$(curl -s --max-time 3 "$API/touch" | jq -r '.data.first // false')

read -r -p "  用户名: " USERNAME
read -r -s -p "  密码: " PASSWORD; echo
[[ -n "$USERNAME" && -n "$PASSWORD" ]] || die "用户名/密码不能为空"

if [[ "$IS_FIRST" == "true" ]]; then
	info "首次使用，注册管理员账号..."
	RESP=$(curl -s -X POST "$API/account" -H 'Content-Type: application/json' \
		-d "$(jq -n --arg u "$USERNAME" --arg p "$PASSWORD" '{username:$u,password:$p}')")
else
	info "已有账号，登录中..."
	RESP=$(curl -s -X POST "$API/login" -H 'Content-Type: application/json' \
		-d "$(jq -n --arg u "$USERNAME" --arg p "$PASSWORD" '{username:$u,password:$p}')")
fi

TOKEN=$(echo "$RESP" | jq -r '.data.token // empty')
[[ -n "$TOKEN" ]] || die "登录/注册失败：$(echo "$RESP" | jq -r '.message // .errorCode // "未知错误"')"
info "已获取 token"

AUTH=(-H "Authorization: $TOKEN" -H 'Content-Type: application/json')

# ── 导入订阅 ──────────────────────────────────────────────────────
step "导入订阅"
read -r -p "  订阅地址: " SUB_URL
[[ -n "$SUB_URL" ]] || die "订阅地址不能为空"
# 注：若自动识别失败，可加 "kind":"subscription" 显式指定
RESP=$(curl -s -X POST "$API/import" "${AUTH[@]}" \
	-d "$(jq -n --arg url "$SUB_URL" '{url:$url}')")
[[ "$(echo "$RESP" | jq -r '.code')" == "SUCCESS" ]] || die "导入失败：$(echo "$RESP" | jq -r '.message // .errorCode')"
info "订阅已导入"

# ── 配置透明代理 + RoutingA ───────────────────────────────────────
step "配置 TUN 透明代理 + RoutingA 分流 + 嗅探"
RESP=$(curl -s -X PUT "$API/setting" "${AUTH[@]}" -d '{
  "transparent": "pac",
  "transparentType": "tun",
  "pacMode": "routingA",
  "inboundSniffing": "http,tls,quic"
}')
[[ "$(echo "$RESP" | jq -r '.code')" == "SUCCESS" ]] || die "设置失败：$(echo "$RESP" | jq -r '.message // .errorCode')"
info "设置完成"

if [[ -f "$RULES_FILE" ]]; then
	info "导入 RoutingA 分流规则：$RULES_FILE"
	RESP=$(curl -s -X PUT "$API/routingA" "${AUTH[@]}" \
		-d "$(jq -Rs '{routingA: .}' < "$RULES_FILE")")
	[[ "$(echo "$RESP" | jq -r '.code')" == "SUCCESS" ]] \
		|| info "规则导入失败（可稍后在 Web UI 手动导入）：$(echo "$RESP" | jq -r '.message // .errorCode')"
else
	info "未找到 $RULES_FILE，跳过规则导入"
fi

# ── 启动核心 ──────────────────────────────────────────────────────
step "启动 v2ray 核心"
RESP=$(curl -s -X POST "$API/v2ray" "${AUTH[@]}")
[[ "$(echo "$RESP" | jq -r '.code')" == "SUCCESS" ]] || die "启动失败：$(echo "$RESP" | jq -r '.message // .errorCode')"

echo -e "\n\033[1;32m✓ 完成！透明代理已就绪，可继续执行 ./install.sh\033[0m"
