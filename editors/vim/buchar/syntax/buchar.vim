" SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
" SPDX-License-Identifier: MIT

if exists('b:current_syntax')
  finish
endif

syntax case match
syntax sync fromstart

syntax keyword bucharDeclaration let var def type record enum module import
syntax keyword bucharDeclaration basedim dim unit prefix using rules rule
syntax keyword bucharDeclaration initialization finalization expr derive ref own
syntax keyword bucharKeyword if else while for in where at return match case
syntax keyword bucharKeyword break continue with rebase show and nand or xor not
syntax keyword bucharKeyword shl shr is as
syntax keyword bucharType bool void int int8 int16 int32 int64 uint8 uint16
syntax keyword bucharType uint32 uint64 float complex bigint char variant string str tuple
syntax keyword bucharType array dynarray vector matrix sparsearray sparsematrix
syntax keyword bucharType view list set assoc quantity file binwriter binreader
syntax keyword bucharType textwriter textreader direct_analysis direct_factor
syntax keyword bucharBuiltin print input real imag conj arg abs2 len concat copy
syntax keyword bucharBuiltin pos insert delete sqrt sin cos tan asin acos atan
syntax keyword bucharBuiltin atan2 exp ln log2 log10 expm1 log1p abs min max
syntax keyword bucharBuiltin round floor ceil trunc ord chr pred succ dot outer norm
syntax keyword bucharBuiltin transpose adjoint axpy hadamard scale_into divide_into
syntax keyword bucharBuiltin fill_into copy_into hadamard_into spmv_into
syntax keyword bucharBuiltin spmv_transpose_into sptrsv_lower_into
syntax keyword bucharBuiltin sptrsv_unit_lower_into sptrsv_diagonal_into
syntax keyword bucharBuiltin sptrsv_upper_into sptrsv_lower_transpose_into
syntax keyword bucharBuiltin sptrsv_unit_lower_transpose_into
syntax keyword bucharBuiltin sptrsv_diagonal_transpose_into
syntax keyword bucharBuiltin sptrsv_upper_transpose_into ilu0_into ic0_into
syntax keyword bucharBuiltin ilu0_apply_into ic0_apply_into permute_rows
syntax keyword bucharBuiltin permute_columns inverse_permutation scale_rows
syntax keyword bucharBuiltin scale_columns direct_analyze_into direct_factor_into
syntax keyword bucharBuiltin direct_solve_into direct_release axpby_into sum
syntax keyword bucharBuiltin minimum maximum swap sqrt_into abs_into floor_into
syntax keyword bucharBuiltin ceil_into sin_into cos_into tan_into asin_into
syntax keyword bucharBuiltin acos_into atan_into exp_into ln_into log10_into
syntax keyword bucharBuiltin expm1_into log1p_into open exists remove savebin loadbin savetxt
syntax keyword bucharBuiltin loadtxt range now cycles unix_ms argc argv
syntax keyword bucharConstant true false pi e I csr io_success io_not_found
syntax keyword bucharConstant io_permission io_exists io_closed io_invalid
syntax keyword bucharConstant io_full io_device io_format dfc_llt dfc_ldlt
syntax keyword bucharConstant dfc_lu dfc_qr dfp_native dfp_dense_reference
syntax keyword bucharConstant dfp_auto dfp_external_required

syntax match bucharSymbolicOperator /@[A-Za-z_][A-Za-z0-9_]*/
syntax match bucharMember /\.[A-Za-z_][A-Za-z0-9_]*\ze\s*(/
syntax match bucharProperty /\.[A-Za-z_][A-Za-z0-9_]*\>\%\(\s*(\)\@!/
syntax match bucharFunction /\<[A-Za-z_][A-Za-z0-9_]*\ze\s*(/
syntax match bucharNumber /\<\d\+\>\|\%(^\|[^A-Za-z0-9_]\)\zs\%\(\d\+\.\d*\|\.\d\+\)\%([eE][+-]\=\d\+\)\=\|\<\d\+[eE][+-]\=\d\+\>/
syntax match bucharOperator /><\|<<\|>>\|==\|!=\|<=\|>=\|:=\|+=\|-=\|\*=\|\/=\|%=\|\.\.\|->\|\/\/\|[+\-*\/%^=<>]/
syntax match bucharBlockTerminator /::/

syntax region bucharDoubleString start=/"/ skip=/\\./ end=/"/
syntax region bucharCharacter start=/'/ skip=/\\./ end=/'/
syntax match bucharLineComment /#.*/ contains=@Spell
syntax region bucharBlockComment start=/\/\*/ end=/\*\// contains=bucharBlockComment,@Spell

highlight default link bucharDeclaration StorageClass
highlight default link bucharKeyword Keyword
highlight default link bucharType Type
highlight default link bucharBuiltin Function
highlight default link bucharConstant Constant
highlight default link bucharSymbolicOperator PreProc
highlight default link bucharMember Function
highlight default link bucharProperty Identifier
highlight default link bucharFunction Function
highlight default link bucharNumber Number
highlight default link bucharOperator Operator
highlight default link bucharBlockTerminator Keyword
highlight default link bucharDoubleString String
highlight default link bucharCharacter Character
highlight default link bucharLineComment Comment
highlight default link bucharBlockComment Comment

let b:current_syntax = 'buchar'
