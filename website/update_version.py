#!/usr/bin/env python3
"""
自动从 pubspec.yaml 同步版本号到网页
用法: python update_version.py
"""

from pathlib import Path
import re

SCRIPT_DIR = Path(__file__).resolve().parent


def get_version_from_pubspec(pubspec_path=None):
    """从 pubspec.yaml 读取版本号"""
    pubspec_path = Path(pubspec_path) if pubspec_path else SCRIPT_DIR / '..' / 'stepup_app' / 'pubspec.yaml'
    try:
        content = pubspec_path.read_text(encoding='utf-8')

        # 匹配 version: x.x.x 格式
        match = re.search(r'^version:\s*([\d.]+)', content, re.MULTILINE)
        if match:
            return match.group(1)
        else:
            print("错误: 无法在 pubspec.yaml 中找到版本号")
            return None
    except FileNotFoundError:
        print(f"错误: 找不到文件 {pubspec_path}")
        return None
    except Exception as e:
        print(f"错误: 读取 pubspec.yaml 时出错: {e}")
        return None


def update_script_js(version, script_path=None):
    """更新 script.js 中的版本号"""
    script_path = Path(script_path) if script_path else SCRIPT_DIR / 'script.js'
    try:
        content = script_path.read_text(encoding='utf-8')

        # 替换 APP_VERSION 常量
        new_content, count = re.subn(
            r"const APP_VERSION = '[\d.]+';",
            f"const APP_VERSION = '{version}';",
            content
        )
        if count == 0:
            print(f"错误: 未在 {script_path} 中找到 APP_VERSION 常量")
            return False

        if new_content != content:
            script_path.write_text(new_content, encoding='utf-8')

        print(f"[OK] 已更新 {script_path.name}: {version} ({count} 处)")
        return True
    except Exception as e:
        print(f"错误: 更新 {script_path} 时出错: {e}")
        return False


def update_index_html(version, html_path=None):
    """更新 index.html 中的静态回退版本号"""
    html_path = Path(html_path) if html_path else SCRIPT_DIR / 'index.html'
    try:
        content = html_path.read_text(encoding='utf-8')

        # 替换 #version-display 回退文本
        new_content, display_count = re.subn(
            r'(<[^>]*\bid="version-display"[^>]*>)v[\d.]+(</[^>]+>)',
            rf'\g<1>v{version}\g<2>',
            content
        )
        # 替换 .app-version 回退文本
        new_content, app_count = re.subn(
            r'(<[^>]*\bclass="[^"]*\bapp-version\b[^"]*"[^>]*>)版本\s*[\d.]+(</[^>]+>)',
            rf'\g<1>版本 {version}\g<2>',
            new_content
        )
        if display_count == 0 or app_count == 0:
            print(
                f"错误: 未在 {html_path} 中找到全部回退版本号元素 "
                f"(version-display: {display_count}, app-version: {app_count})"
            )
            return False

        if new_content != content:
            html_path.write_text(new_content, encoding='utf-8')

        print(
            f"[OK] 已更新 {html_path.name}: v{version} / 版本 {version} "
            f"(version-display: {display_count} 处, app-version: {app_count} 处)"
        )
        return True
    except Exception as e:
        print(f"错误: 更新 {html_path} 时出错: {e}")
        return False


def main():
    """主函数"""
    print("=" * 50)
    print("StepUp 版本号同步工具")
    print("=" * 50)

    # 获取 pubspec.yaml 中的版本号
    version = get_version_from_pubspec()
    if not version:
        return 1

    print(f"\n从 pubspec.yaml 读取到版本号: {version}\n")

    # 同步更新 script.js 和 index.html 静态回退文本
    js_ok = update_script_js(version)
    html_ok = update_index_html(version)
    if js_ok and html_ok:
        print("\n[OK] 版本号同步完成!")
        print("  请记得将更改提交到版本控制。")
        return 0
    else:
        print("\n[FAIL] 版本号同步失败!")
        return 1


if __name__ == '__main__':
    exit(main())
