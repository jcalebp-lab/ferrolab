"""PostToolUse: revisa con ruff cada archivo .py editado y avisa a Claude si hay errores (no cambia nada)."""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
from pathlib import Path


def ruff_cmd(root: Path) -> list[str] | None:
    for cand in (root / ".venv" / "bin" / "ruff", root / ".venv" / "Scripts" / "ruff.exe"):
        if cand.exists():
            return [str(cand)]
    if shutil.which("ruff"):
        return ["ruff"]
    if shutil.which("uv"):
        return ["uv", "run", "--no-sync", "ruff"]
    return None


def main() -> int:
    try:
        data = json.load(sys.stdin)
    except ValueError:
        return 0
    raw = (data.get("tool_input") or {}).get("file_path") or ""
    if not raw.endswith(".py"):
        return 0
    root = Path(os.environ.get("CLAUDE_PROJECT_DIR") or data.get("cwd") or ".").resolve()
    path = Path(raw) if Path(raw).is_absolute() else root / raw
    cmd = ruff_cmd(root)
    if cmd is None or not path.exists():
        return 0
    r = subprocess.run([*cmd, "check", "--quiet", "--output-format", "concise", str(path)], cwd=root, capture_output=True, text=True)
    if r.returncode not in (0, 1):
        return 0  # ruff no pudo ejecutarse: no se bloquea el trabajo
    if r.returncode == 1:
        print(f"ruff encontró problemas en {path.name}:\n{r.stdout.strip()[:3000]}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
