import platform
from pathlib import Path


def main() -> None:
    print(f"OS: {platform.system()}")
    print(f"Home: {Path.home()}")
    print(f"Repo: {Path(__file__).resolve().parents[2]}")
