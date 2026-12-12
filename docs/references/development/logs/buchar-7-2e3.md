<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2E3 - SuperLU provider build script fixed

**Commit:** `9c322099` (2026-09-04)

Creating a symlink on Windows requires Developer Mode or SeCreateSymbolicLinkPrivilege. On an ordinary account bsdtar fails that one entry with Invalid argument and exits nonzero — after all 758 real files extracted fine — and `build_superlu_provider.ps1:165` turned that into a hard Fail 'tar failed to unpack the tarball'. So the script aborted before ever building SuperLU, which is why the root stayed unset no matter what you did at the CMake level. It presumably passed during 7-2E on a machine with Developer Mode on, which is exactly the kind of environment dependency the phase was trying to avoid.

Fix in `build_superlu_provider.ps1:165-183`: exclude that one symlink from extraction, then stand in a directory junction to SRC, which needs no privilege and restores the tree the tarball describes. 17 lines added, 1 changed; CRLF and no-BOM encoding preserved
