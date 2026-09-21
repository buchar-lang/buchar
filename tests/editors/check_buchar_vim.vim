" =============================================
" File: tests/editors/check_buchar_vim.vim
" =============================================
" This file is part of the Buchar and Bucle Project.
" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
" BUCLE tests

let s:root = fnamemodify(expand('<sfile>:p'), ':h:h:h')
execute 'set runtimepath^=' . fnameescape(s:root . '/editors/vim/buchar')
filetype plugin indent on
syntax on

function! s:syntax_at(pattern, offset) abort
  call cursor(1, 1)
  let position = searchpos(a:pattern)
  call assert_notequal(0, position[0], 'missing fixture text: ' . a:pattern)
  return synIDattr(synID(position[0], position[1] + a:offset, 1), 'name')
endfunction

execute 'edit ' . fnameescape(s:root . '/editors/buchar/fixtures/lexical.bu')
call assert_equal('buchar', &filetype)
call assert_equal('buchar', b:current_syntax)
call assert_equal('# %s', &l:commentstring)
call assert_equal('GetBucharIndent()', &l:indentexpr)
call assert_equal('bucharBlockComment', s:syntax_at('Nested block comment', 0))
call assert_equal('bucharDeclaration', s:syntax_at('\<import\>', 0))
call assert_equal('bucharDeclaration', s:syntax_at('\<let escaped\>', 0))
call assert_equal('bucharDoubleString', s:syntax_at('"line', 0))
call assert_equal('bucharType', s:syntax_at('\<char\>', 0))
call assert_equal('bucharCharacter', s:syntax_at("'B'", 0))
call assert_equal('bucharBuiltin', s:syntax_at('\<chr\ze(', 0))
call assert_equal('bucharBuiltin', s:syntax_at('\<print\ze(', 0))
call assert_equal('bucharBuiltin', s:syntax_at('\<scale_into\ze(', 0))
call assert_equal('bucharMember', s:syntax_at('\.dimensions\>', 1))
call assert_equal('bucharProperty', s:syntax_at('\.len\>', 1))
call assert_equal('bucharOperator', s:syntax_at('><', 0))

execute 'edit ' . fnameescape(s:root . '/editors/buchar/fixtures/symbolic.buex')
call assert_equal('buchar', &filetype)
call assert_equal('bucharSymbolicOperator',
      \ s:syntax_at('@generic_editor_operator', 0))

enew!
setlocal filetype=buchar
call setline(1, ['if true:', 'print("yes");', '::'])
normal! gg=G
call assert_equal(0, indent(1))
call assert_equal(4, indent(2))
call assert_equal(0, indent(3))

if !empty(v:errors)
  for error in v:errors
    echomsg error
  endfor
  cquit
endif
qall!
