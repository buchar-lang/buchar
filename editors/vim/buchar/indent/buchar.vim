" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: MIT

if exists('b:did_indent')
  finish
endif
let b:did_indent = 1

setlocal autoindent
setlocal indentexpr=GetBucharIndent()
setlocal indentkeys=o,O,0::,0=else,0=case

let b:undo_indent = 'setlocal autoindent< indentexpr< indentkeys<'

if exists('*GetBucharIndent')
  finish
endif

function! GetBucharIndent() abort
  let lnum = prevnonblank(v:lnum - 1)
  if lnum == 0
    return 0
  endif

  let amount = indent(lnum)
  let previous = getline(lnum)
  let current = getline(v:lnum)

  if previous =~# ':\s*\%(#.*\)\?$' && previous !~# '^\s*::'
    let amount += shiftwidth()
  endif
  if current =~# '^\s*\%(::\|else\>\|case\>\)'
    let amount -= shiftwidth()
  endif
  return max([amount, 0])
endfunction
