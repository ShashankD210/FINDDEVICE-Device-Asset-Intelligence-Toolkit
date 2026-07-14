import os
import sys
import webview


def resource_path(relative_path):
    """Resolve path to bundled resource, works for dev and for PyInstaller onefile builds."""
    base_path = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
    return os.path.join(base_path, relative_path)


def main():
    html_path = resource_path(os.path.join("assets", "index.html"))
    webview.create_window(
        "Device & asset intelligence",
        html_path,
        width=860,
        height=760,
        min_size=(680, 560),
        background_color="#10161C",
    )
    webview.start(gui='gtk' if sys.platform == 'linux' else 'default')


if __name__ == "__main__":
    main()
