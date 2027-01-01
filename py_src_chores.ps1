#Requires -Version 7.0

<#
============================================================
py_src_chores.ps1 (ALL-PY-SRC-REPOS)
============================================================
Updated: 2026-06-27

Update dependencies, lint, test, and build docs.
For Python source repos only.

Run with:
.\py_src_chores.ps1
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

uv self update
uv python pin 3.14
uv lock --upgrade
uv sync --extra dev --extra docs --upgrade

uvx prek install --force
uvx prek update --freeze --cooldown-days 7

git add -A
uvx prek run --all-files
# repeat if changes were made
uvx prek run --all-files

# run common chores
uv run ruff format .
uv run ruff check . --fix
uv run ty check
uv run python -m pytest
uv run python -m zensical build

Write-Host "All commands executed successfully."
Write-Host "Run a Python module to verify .venv/ is working correctly."
