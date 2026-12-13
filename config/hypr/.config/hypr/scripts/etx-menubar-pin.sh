#!/usr/bin/env python3
"""切换 ETX 浮动菜单栏的置顶(pin)状态。

Hyprland 的 pin = 置顶 + 在所有 workspace 显示；取消 pin 时窗口会落到
「当前所在 workspace」而非原来的 workspace。本脚本在取消 pin 后，把菜单栏
自动送回 ETX 会话窗口（远程桌面）所在的 workspace，避免它走散。
"""
import json
import subprocess


def clients():
    out = subprocess.run(
        ["hyprctl", "clients", "-j"], capture_output=True, text=True
    ).stdout
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return []


def dispatch(*args):
    subprocess.run(["hyprctl", "dispatch", *args])


def main():
    cs = clients()

    # 1) 菜单栏：class 为 "Exceed TurboX" 且是浮动的那个
    menu = next(
        (c for c in cs if c.get("class") == "Exceed TurboX" and c.get("floating")),
        None,
    )
    if not menu:
        return
    addr = menu["address"]

    # 2) 会话窗口（远程桌面）所在 workspace：标题含 "Exceed TurboX Client" 且非浮动
    session_ws = None
    for c in cs:
        if not c.get("floating") and "Exceed TurboX Client" in (c.get("title") or ""):
            session_ws = c.get("workspace", {}).get("id")
            break

    # 3) 切换置顶
    dispatch("pin", f"address:{addr}")

    # 4) 若切换后为非置顶，则移回会话所在 workspace
    cs2 = clients()
    pinned = next(
        (c.get("pinned") for c in cs2 if c.get("address") == addr), None
    )
    if pinned is False and session_ws is not None:
        dispatch("movetoworkspacesilent", f"{session_ws},address:{addr}")


if __name__ == "__main__":
    main()
