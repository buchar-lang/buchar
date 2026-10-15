" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: MIT

if exists('current_compiler')
  finish
endif
let current_compiler = 'buchar'

let s:save_cpo = &cpo
set cpo&vim

CompilerSet makeprg=buchar\ compile\ --emit\ ll\ -o\ out/buchar\ %:S
CompilerSet errorformat=%E%f:%l:%c:\ error[B%n]:\ %m,%E%f:%l:%c:\ error:\ %m,%W%f:%l:%c:\ warning:\ %m,%I%f:%l:%c:\ note:\ %m,%-G%.%#

let &cpo = s:save_cpo
unlet s:save_cpo
