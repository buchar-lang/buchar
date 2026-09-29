# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# BUCHAR/INSTALL-3 S5 - per-generator CPack settings.
#
# CPack includes this file once per generator, with CPACK_GENERATOR set to the
# one it is about to run. That is the only place a setting can differ between
# the portable archive and the installer, because both are produced from one
# CPackConfig.cmake.
#
# Why the name is set HERE rather than through
# CPACK_INNOSETUP_SETUP_OutputBaseFilename, which looks like the obvious
# place: the generator computes the file it will copy out of the staging
# directory from CPACK_PACKAGE_FILE_NAME, and sets Inno's OutputBaseFilename
# from the same value. Overriding only the directive makes ISCC write one name
# and CPack look for another, and the failure is a copy error after a
# successful compile - measured, not reasoned.

if(CPACK_GENERATOR STREQUAL "INNOSETUP")
  # buchar-<version>-win-x64-setup.exe, beside buchar-<version>-win-x64.zip.
  # The architecture stays in the name because a download page lists both and
  # BUCHAR/INSTALL-4 publishes a SHA-256 for each.
  set(CPACK_PACKAGE_FILE_NAME "${CPACK_PACKAGE_FILE_NAME}-setup")
endif()
