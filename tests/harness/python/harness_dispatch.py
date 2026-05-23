#!/usr/bin/env python3

import argparse
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parent.parent.parent


def run_script(script_name: str, args: list[str]) -> int:
    script = SCRIPT_DIR / script_name
    cmd = [sys.executable, str(script), *args]
    print(" ".join(cmd), flush=True)
    completed = subprocess.run(cmd, cwd=REPO_ROOT)
    return completed.returncode


def frontend_args(args: argparse.Namespace) -> tuple[str, list[str]]:
    if args.language == "bubas":
        if args.update:
            cmd_args: list[str] = ["--update"]
            if args.path:
                cmd_args.append(args.path)
            if args.write_missing:
                cmd_args.append("--write-missing")
            if args.force:
                cmd_args.append("--force")
            return "run_bubas_frontend.py", cmd_args
        cmd_args = [args.filter] if args.filter else []
        return "run_bubas_frontend.py", cmd_args

    if args.update:
        cmd_args: list[str] = []
        if args.path:
            cmd_args.append(args.path)
        if args.write_missing:
            cmd_args.append("--write-missing")
        if args.force:
            cmd_args.append("--force")
        return "update_golden.py", cmd_args

    cmd_args = [args.filter] if args.filter else []
    return "run.py", cmd_args


def sem_args(args: argparse.Namespace) -> tuple[str, list[str]]:
    if args.update:
        cmd_args: list[str] = []
        if args.path:
            cmd_args.append(args.path)
        if args.write_missing:
            cmd_args.append("--write-missing")
        if args.force:
            cmd_args.append("--force")
        return "update_golden_sem.py", cmd_args

    cmd_args = [args.filter] if args.filter else []
    return "run_sem.py", cmd_args


def compile_args(args: argparse.Namespace) -> tuple[str, list[str]]:
    cmd_args: list[str] = []
    if args.update:
        cmd_args.append("--write-golden")
    if args.filter:
        cmd_args.append(args.filter)
    return "run_bubas_compile.py", cmd_args


def validate_args(parser: argparse.ArgumentParser, args: argparse.Namespace) -> None:
    if not args.update and (args.write_missing or args.force):
        parser.error("--write-missing and --force require --update")

    if args.update and args.filter:
        if not (args.language == "bubas" and args.suite == "compile"):
            parser.error("--filter is for run mode; use --path for update mode")

    if args.suite == "all" and args.path:
        parser.error("--path is only valid with frontend or sem, not all")

    if args.language == "bubas" and args.suite == "sem":
        parser.error("bubas currently uses the compile suite instead of sem")

    if args.language == "pascalli" and args.suite == "compile":
        parser.error("pascalli currently uses the sem suite for full-pipeline checks")

    if args.language == "bubas" and args.suite == "compile" and (args.write_missing or args.force):
        parser.error("bubas compile updates use --update, not --write-missing or --force")


def dispatch(args: argparse.Namespace) -> int:
    if args.suite == "frontend":
        script, cmd_args = frontend_args(args)
        return run_script(script, cmd_args)

    if args.suite == "sem":
        script, cmd_args = sem_args(args)
        return run_script(script, cmd_args)

    if args.suite == "compile":
        script, cmd_args = compile_args(args)
        return run_script(script, cmd_args)

    scripts = [frontend_args(args), sem_args(args) if args.language == "pascalli" else compile_args(args)]
    ok = True
    for script, cmd_args in scripts:
        ok = run_script(script, cmd_args) == 0 and ok
    return 0 if ok else 1
