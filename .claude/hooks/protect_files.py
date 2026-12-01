"""PreToolUse: impide editar migraciones ya aplicadas y archivos .env con secretos.

Las migraciones de database/migrations que ya están en git se aplicaron en Supabase; db_setup.py guarda su
checksum y falla si cambian (pasó una vez). Para cambiar el esquema se crea una migración NUEVA (0006_..., etc.).
"""

from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path


def main() -> int:
    try:
        data = json.load(sys.stdin)
    except ValueError:
        return 0
    ti = data.get("tool_input") or {}
    raw = ti.get("file_path") or ti.get("notebook_path")
    if not raw:
        return 0
    root = Path(os.environ.get("CLAUDE_PROJECT_DIR") or data.get("cwd") or ".").resolve()
    path = Path(raw)
    path = (path if path.is_absolute() else root / path).resolve()
    try:
        rel = path.relative_to(root).as_posix()
    except ValueError:
        return 0
    name = path.name
    if name == ".env" or (name.startswith(".env.") and name != ".env.example"):
        print(f"Bloqueado: {rel} guarda secretos. Nunca se editan ni se suben a git; "
              "pide al propietario que lo cambie a mano.", file=sys.stderr)
        return 2
    if rel.startswith("database/migrations/") and rel.endswith(".sql"):
        tracked = subprocess.run(["git", "ls-files", "--error-unmatch", rel], cwd=root,
                                 capture_output=True).returncode == 0
        if tracked:
            print(f"Bloqueado: {rel} es una migración ya aplicada (db_setup.py comprueba su checksum y fallaría). "
                  "Crea una migración nueva con el número siguiente.", file=sys.stderr)
            return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
