# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# BUCHAR/INSTALL-4 S7 - sign the payload CPack is about to package
# (DG-INSTALL-4-D).
#
# WHY SIGNING HAPPENS HERE AND NOT ON THE INSTALL IMAGE. CPack does not package
# `out/install/<version>-buchar/`. It re-runs the install rules from the build tree
# into a staging directory of its own, once per generator, so a PE signed in
# the staged image never reaches the archive or the installer. That was
# measured, not reasoned: the release sequence `OTHER/SIGN-1B` documented
# signed the image and then produced an installer whose own signature was valid
# over a `buchar.exe` that carried none - DG-SIGN-1-C's rejected option C2,
# arrived at exactly the way `sign_image.ps1`'s header warns about.
#
# CPACK_PRE_BUILD_SCRIPTS runs after that staging and before compression, so
# this is the one point where the files that ship are on disk and signable. It
# runs once per generator, so the ZIP and the Inno Setup payload are each
# signed where they sit. Inno still signs the installer and its generated
# uninstaller through its own SignTool directive; this covers what they carry.
#
# Signing an already-signed file replaces its signature, so the ordering
# between this and any earlier sign_image.ps1 run on the build does not matter.
#
# Only included when BUCHAR_SIGN_THUMBPRINT is set, so an unsigned build never
# reaches it and never needs a key.

if(NOT CPACK_TEMPORARY_DIRECTORY OR NOT IS_DIRECTORY "${CPACK_TEMPORARY_DIRECTORY}")
  message(FATAL_ERROR
    "BUCHAR/INSTALL-4: CPack gave no staging directory to sign "
    "(CPACK_TEMPORARY_DIRECTORY='${CPACK_TEMPORARY_DIRECTORY}'). Refusing to "
    "package a payload that was meant to be signed and was not.")
endif()

find_program(_BUCHAR_POWERSHELL NAMES powershell pwsh REQUIRED)
message(STATUS
  "BUCHAR payload signing (${CPACK_GENERATOR}): ${CPACK_TEMPORARY_DIRECTORY}")
execute_process(
  COMMAND "${_BUCHAR_POWERSHELL}" -NoProfile -ExecutionPolicy Bypass
          -File "${CPACK_BUCHAR_SIGN_SCRIPT}"
          -Image "${CPACK_TEMPORARY_DIRECTORY}"
          -Thumbprint "${CPACK_BUCHAR_SIGN_THUMBPRINT}"
          -TimestampUrl "${CPACK_BUCHAR_SIGN_TIMESTAMP_URL}"
          -SignTool "${CPACK_BUCHAR_SIGNTOOL}"
  RESULT_VARIABLE _BUCHAR_SIGN_RC)
if(NOT _BUCHAR_SIGN_RC EQUAL 0)
  message(FATAL_ERROR
    "BUCHAR/INSTALL-4: signing the ${CPACK_GENERATOR} payload failed "
    "(exit ${_BUCHAR_SIGN_RC}); no package was produced from it.")
endif()
