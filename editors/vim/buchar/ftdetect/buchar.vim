" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: MIT

augroup buchar_filetype
  autocmd!
  autocmd BufNewFile,BufRead *.bu,*.buex setfiletype buchar
augroup END
