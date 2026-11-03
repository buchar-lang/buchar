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

# CLI/BUCLE-LAB-5, DG-BUCLE-LAB-2-A as amended: the same file is also the one
# place a product can differ, because `cpack -D CPACK_BUCHAR_PRODUCT=bglab` is
# applied after CPackConfig.cmake is read and before this file is. BUCHAR is
# the default, so a plain `cpack` packages what it always did. The bglab
# values are the CPACK_BGLAB_* set CMakeLists.txt writes beside BUCHAR's.
if(NOT CPACK_BUCHAR_PRODUCT)
  set(CPACK_BUCHAR_PRODUCT "buchar")
endif()

if(CPACK_BUCHAR_PRODUCT STREQUAL "bglab")
  set(CPACK_PACKAGE_NAME              "bglab")
  set(CPACK_PACKAGE_FILE_NAME         "bglab-${CPACK_PACKAGE_VERSION}-win-x64")
  # %LOCALAPPDATA%\Programs\BUCLE\bglab: a BUCLE folder leaves room for a
  # later BUCLE tool beside it (DG-BUCLE-LAB-5-A).
  set(CPACK_PACKAGE_INSTALL_DIRECTORY "BUCLE\\bglab")
  set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "${CPACK_BGLAB_DESCRIPTION_SUMMARY}")
  set(CPACK_COMPONENTS_ALL            ${CPACK_BGLAB_COMPONENTS})
  # The archive generator ignores CPACK_COMPONENTS_ALL while
  # CPACK_ARCHIVE_COMPONENT_INSTALL is OFF and runs a plain install - which is
  # BUCHAR's image, the bglab components being EXCLUDE_FROM_ALL. Measured: the
  # first bglab zip held buchar.exe and no bglab.exe. So the bglab archive
  # installs its components by name, all of them into one archive.
  set(CPACK_ARCHIVE_COMPONENT_INSTALL ON)
  set(CPACK_COMPONENTS_GROUPING       "ALL_COMPONENTS_IN_ONE")
  # A component archive has its own switch for the top-level folder, off by
  # default. On, the zip unpacks to bglab-<version>-win-x64\ as BUCHAR's does
  # to its own, and release.py's signature check finds it there. The ZIP only:
  # the Inno Setup generator reads the same switch and would then install
  # every file one folder below {app} - measured.
  if(CPACK_GENERATOR STREQUAL "ZIP")
    set(CPACK_COMPONENT_INCLUDE_TOPLEVEL_DIRECTORY ON)
  endif()

  set(CPACK_INNOSETUP_PROGRAM_MENU_FOLDER "bglab")
  set(CPACK_INNOSETUP_ICON_FILE           "${CPACK_BGLAB_ICON_FILE}")
  set(CPACK_INNOSETUP_MENU_LINKS
      "docs/index.html"
      "bglab documentation"
      "docs/bglab/user/getting_started.html"
      "Getting started with bglab"
      "docs/howto/learn_grammars_with_bglab.html"
      "Learn grammars with bglab")
  set(CPACK_INNOSETUP_SETUP_AppId         "{${CPACK_BGLAB_APP_GUID}")
  # Apps & features shows bglab.exe's own icon (BUCLE/GRAPHICS-3), as it
  # shows buchar.exe's for BUCHAR.
  set(CPACK_INNOSETUP_SETUP_UninstallDisplayIcon "{app}\\bglab.exe")
  # No file types: a grammar is opened by an editor, not by bglab.
  set(CPACK_INNOSETUP_SETUP_ChangesAssociations "no")
  set(CPACK_INNOSETUP_EXTRA_SCRIPTS       ${CPACK_BGLAB_EXTRA_SCRIPTS})
  set(CPACK_INNOSETUP_CODE_FILES          ${CPACK_BGLAB_CODE_FILES})

  # BUCHAR's macros are dropped rather than left for a script that never
  # names them, so the generated script says what this installer is.
  unset(CPACK_INNOSETUP_DEFINE_BucharVsix)
  unset(CPACK_INNOSETUP_DEFINE_BucharExe)
  unset(CPACK_INNOSETUP_DEFINE_BucharAppId)
  unset(CPACK_INNOSETUP_DEFINE_BucharDefaultComponents)
  set(CPACK_INNOSETUP_DEFINE_BglabAppId   "${CPACK_BGLAB_APP_GUID}")
  # DG-BGLAB-1-C: the .vsix the installer's VS Code step hands to `code`.
  set(CPACK_INNOSETUP_DEFINE_BglabVsix    "${CPACK_BGLAB_VSIX_NAME}")
  set(CPACK_INNOSETUP_DEFINE_BglabDefaultComponents
      "${CPACK_BGLAB_DEFAULT_COMPONENTS}")
elseif(NOT CPACK_BUCHAR_PRODUCT STREQUAL "buchar")
  message(FATAL_ERROR
    "CPACK_BUCHAR_PRODUCT='${CPACK_BUCHAR_PRODUCT}' names no product; "
    "use buchar (the default) or bglab.")
endif()

if(CPACK_GENERATOR STREQUAL "INNOSETUP")
  # <product>-<version>-win-x64-setup.exe, beside <product>-<version>-win-x64.zip.
  # The architecture stays in the name because a download page lists both and
  # BUCHAR/INSTALL-4 publishes a SHA-256 for each.
  set(CPACK_PACKAGE_FILE_NAME "${CPACK_PACKAGE_FILE_NAME}-setup")
endif()
