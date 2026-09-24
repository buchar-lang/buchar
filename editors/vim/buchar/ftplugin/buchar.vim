" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: MIT

if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1

setlocal commentstring=#\ %s
setlocal comments=s1:/*,mb:*,ex:*/,b:#
setlocal suffixesadd=.bu,.buex
setlocal expandtab
setlocal shiftwidth=4
setlocal softtabstop=4

command! -buffer BucharCompile update <bar> compiler buchar <bar> make

let b:undo_ftplugin = 'setlocal commentstring< comments< suffixesadd<'
      \ . ' expandtab< shiftwidth< softtabstop<'
      \ . ' | silent! delcommand BucharCompile'
