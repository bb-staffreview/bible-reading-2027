#!/usr/bin/env python3
"""
合併版打包腳本：把 photos/*.webp 轉成 Base64 Data URI，內嵌進 index.html，
輸出可離線、單檔直接開啟（可丟 LINE）的 index-standalone.html。

用法：
  python3 build.py
開發時請編輯 index.html（用外部 photos/ 圖片），要分享時再跑這支產出單檔版。
"""
from __future__ import annotations
import base64
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SRC = ROOT / "index.html"
OUT = ROOT / "index-standalone.html"
PHOTOS = ROOT / "photos"

KEYS = ["stage0", "stage1", "stage2", "stage3", "stage4", "stage5", "stage6", "forest"]


def main() -> None:
    html = SRC.read_text(encoding="utf-8")
    replaced = 0
    for key in KEYS:
        webp = PHOTOS / f"{key}.webp"
        if not webp.exists():
            raise FileNotFoundError(f"找不到圖片：{webp}")
        uri = "data:image/webp;base64," + base64.b64encode(webp.read_bytes()).decode("ascii")
        ref = f"photos/{key}.webp"
        if ref not in html:
            print(f"[警告] index.html 找不到引用：{ref}")
            continue
        html = html.replace(ref, uri)
        replaced += 1

    OUT.write_text(html, encoding="utf-8")
    print(f"已內嵌 {replaced} 張圖片 -> {OUT} ({OUT.stat().st_size / 1024:.1f} KB)")


if __name__ == "__main__":
    main()
