#!/usr/bin/env python
"""PreToolUse backstop for the repository Git-safety policy.

AGENTS.md / CLAUDE.md, "Development and Git safety": the maintainer owns every
operation that writes Git refs, history, or remotes. Agents own working-tree
content only.

Reads a PreToolUse hook payload on stdin and denies any Bash command invoking a
ref-writing, history-writing, remote, or destructive git verb. Every git
invocation in the command is evaluated separately, so a chained or substituted
one cannot ride along behind a harmless first command. The harness runs this
regardless of permission mode or allowlist contents, so it holds even if the
mode is widened or a stray allow rule is added.
"""

import json
import re
import sys

# Ref-writing, history-writing, remote, or working-tree-destructive verbs.
BANNED = {
    "am", "bisect", "checkout", "cherry-pick", "clean", "clone", "commit",
    "fetch", "filter-branch", "filter-repo", "gc", "init", "merge", "mv",
    "notes", "prune", "pull", "push", "rebase", "reflog", "remote", "replace",
    "reset", "restore", "revert", "rm", "stash", "submodule", "switch",
    "symbolic-ref", "tag", "update-index", "update-ref", "worktree",
}

# Read-only sub-forms of banned verbs, keyed by the token that follows the
# verb. None means the bare verb with no sub-command. `git worktree list` is
# named by the policy itself as the way to identify worktrees.
READ_ONLY = {
    "worktree": {"list"},
    "stash": {"list", "show"},
    "reflog": {None, "show"},
    "remote": {None, "-v", "--verbose", "show", "get-url"},
    "tag": {None, "-l", "--list", "-n"},
    "notes": {None, "list", "show"},
    "submodule": {None, "status", "summary"},
    "bisect": {"log", "view"},
}

# A `git` invocation at a command boundary: start of string, or after a
# separator (; & | ( ) ` newline). Global options are skipped so
# `git -C path commit` is caught too. Captures the verb and the token after it.
INVOCATION = re.compile(
    r"(?:^|[;&|()`\n])\s*"
    r"git(?:\s+(?:-[A-Za-z]\s*\S*|--[\w-]+(?:=\S+)?))*\s+"
    r"([\w-]+)"
    r"(?:\s+([^\s;&|()`]+))?",
    re.I,
)

POLICY = (
    "Blocked by .claude/hooks/block_git_refwrites.py. The repository policy "
    "(AGENTS.md, 'Development and Git safety') reserves every ref-writing, "
    "history-writing, remote, and destructive git operation to the "
    "maintainer; agents own working-tree content only. Do not retry or work "
    "around this - report what needs doing and let Pavel run it."
)


def deny(reason):
    json.dump(
        {
            "hookSpecificOutput": {
                "hookEventName": "PreToolUse",
                "permissionDecision": "deny",
                "permissionDecisionReason": reason,
            }
        },
        sys.stdout,
    )
    sys.exit(0)


def check(verb, following, command):
    verb = verb.lower()

    if verb in BANNED:
        allowed = READ_ONLY.get(verb)
        if allowed is not None:
            token = following.lower() if following else None
            if token in allowed:
                return
        deny("%s (refused verb: 'git %s')" % (POLICY, verb))

    # `git config` may read but never write.
    if verb == "config" and not re.search(
        r"--(?:get|get-all|get-regexp|list|show-origin|show-scope)\b", command
    ):
        deny(
            "Blocked: 'git config' may only read "
            "(--get/--get-all/--get-regexp/--list). Writing git config is "
            "maintainer-owned."
        )

    # `git branch` may list but never create, delete, rename, or re-point.
    if verb == "branch" and re.search(
        r"(?:\s-[dDmMcCf](?:\s|$))|--(?:delete|move|copy|force|set-upstream|"
        r"unset-upstream|edit-description)\b",
        command,
    ):
        deny(
            "Blocked: 'git branch' may only list. Creating, deleting, "
            "renaming, or re-pointing a branch is maintainer-owned."
        )


def main():
    try:
        payload = json.load(sys.stdin)
    except (json.JSONDecodeError, ValueError):
        return
    command = (payload.get("tool_input") or {}).get("command") or ""
    if not command:
        return
    for match in INVOCATION.finditer(command):
        check(match.group(1), match.group(2), command)


if __name__ == "__main__":
    main()
