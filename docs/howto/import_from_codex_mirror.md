<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Importing changes from `buchar-codex-mirror` to `buchar-main`

This note summarizes the recommended workflow for transferring selected changes from the disposable Codex mirror repository into the protected main repository.

## Principle

Work in `buchar-codex-mirror`, commit there, and import only the approved commits into `buchar-main`.

The preferred method is:

1. commit the changes in `buchar-codex-mirror`
2. temporarily connect `buchar-main` to the mirror as a local remote
3. fetch the mirror history
4. cherry-pick the selected commit(s) into `buchar-main`
5. optionally remove the temporary remote

This keeps the Codex workspace separated from the main codebase while still allowing controlled import of accepted changes.

---

## Step 1: Commit changes in the mirror

In `buchar-codex-mirror`:

```cmd
git status
git add <files>
git commit -m "Describe the accepted change"
```

Then inspect recent commits and note the hash:

```cmd
git --no-pager log --oneline -n 5
```

---

## Step 2: Add the mirror as a temporary remote in `buchar-main`

In `buchar-main`:

```cmd
git status
git remote add codex D:\PATH\TO\buchar-codex-mirror
git fetch codex
```

Before continuing, ensure the working tree in `buchar-main` is clean:

```cmd
git status
```

---

## Step 3: Review the fetched commits

Useful commands:

```cmd
git branch -r
git --no-pager log --oneline codex/<branch-name> -n 10
```

If `git log` opens a pager, press:

```text
q
```

to return to CMD.

---

## Step 4: Cherry-pick the selected commit

Apply the chosen commit into the current branch of `buchar-main`:

```cmd
git cherry-pick <commit-hash>
```

If several commits are clean and logically separate, cherry-pick them one by one.

---

## Step 5: Handle conflicts if needed

If a conflict occurs:

1. inspect and resolve the conflicted files
2. continue with:

```cmd
git cherry-pick --continue
```

To cancel the cherry-pick:

```cmd
git cherry-pick --abort
```

---

## Step 6: Optionally remove the temporary remote

Removing the remote is **not required**, but it keeps `buchar-main` cleaner and avoids stale `codex/...` remote-tracking branches.

```cmd
git remote remove codex
```

Keeping the remote is also acceptable if mirror-to-main imports are frequent.

---

## Minimal import recipe

If the change is already committed and you know the commit hash:

```cmd
cd /d D:\PATH\TO\buchar-main
git remote add codex D:\PATH\TO\buchar-codex-mirror
git fetch codex
git cherry-pick <commit-hash>
git remote remove codex
```

---

## Recommended practice

- Keep Codex changes in small logical commits.
- Import only reviewed commits.
- Prefer `cherry-pick` over broad merging for day-to-day Codex work.
- Use the mirror as a disposable workspace; use `buchar-main` as the protected canonical repository.
