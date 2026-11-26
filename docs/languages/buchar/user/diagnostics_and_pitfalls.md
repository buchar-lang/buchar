<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Diagnostics and error codes

BUCHAR reports syntax, type, shape, mutability, and dimension failures at their
source before LLVM emission. Many messages carry a code, and each code listed
below has a page with a refused program, the message it produces, why the
compiler refuses it, and a program that compiles.

## Reading a message

A message names the file, the line and the column, then the error with its
code in brackets, as in `error[B0023]:`, and then the source line with a caret
under the place the compiler means. Each page below quotes its message in
full.

The page for a code is also installed with the compiler, and `buchar explain`
prints it in the terminal:

```powershell
buchar explain B0023
```

## Error codes

| Code | What the compiler refused |
| --- | --- |
| [B0001](../errors/B0001.md) | a function declared to return 'void' returns a value |
| [B0002](../errors/B0002.md) | a value's type does not match the type its destination requires |
| [B0003](../errors/B0003.md) | a collection element, key or value does not have the collection's type |
| [B0004](../errors/B0004.md) | a collection conversion's source does not fit the target collection |
| [B0005](../errors/B0005.md) | an initializer's element count does not match the declared shape |
| [B0006](../errors/B0006.md) | an assoc initializer entry is not a unique key-value pair |
| [B0007](../errors/B0007.md) | a bracket literal stands where nothing gives it a type |
| [B0008](../errors/B0008.md) | the element type of a literal cannot be inferred |
| [B0009](../errors/B0009.md) | a constant does not fit the range of its destination type |
| [B0010](../errors/B0010.md) | an integer literal is larger than any integer type holds |
| [B0011](../errors/B0011.md) | a character literal does not hold exactly one character |
| [B0012](../errors/B0012.md) | a literal does not fit a fixed-capacity string |
| [B0013](../errors/B0013.md) | a function is used as a plain value |
| [B0014](../errors/B0014.md) | a type alias is used as a constructor |
| [B0015](../errors/B0015.md) | no operator is defined for these operand types |
| [B0016](../errors/B0016.md) | collection operands have incompatible ranks or extents |
| [B0017](../errors/B0017.md) | dense and sparse storage are combined directly |
| [B0018](../errors/B0018.md) | a complex power has no defined branch |
| [B0019](../errors/B0019.md) | a constant is divided by zero |
| [B0020](../errors/B0020.md) | a constant is shifted by a negative count |
| [B0021](../errors/B0021.md) | zero is raised to a constant negative power |
| [B0022](../errors/B0022.md) | a combination the compiler does not support |
| [B0023](../errors/B0023.md) | quantities of different dimensions are combined |
| [B0024](../errors/B0024.md) | an argument that must be dimensionless carries a dimension |
| [B0025](../errors/B0025.md) | a value's dimension differs from its declared dimension |
| [B0026](../errors/B0026.md) | a quantity is used outside a 'using' block |
| [B0027](../errors/B0027.md) | a dimensional system is unknown |
| [B0028](../errors/B0028.md) | a dimension name is ambiguous between the systems in scope |
| [B0029](../errors/B0029.md) | a scaled unit is used where a coherent unit is required |
| [B0030](../errors/B0030.md) | no conversion rules connect the two dimensional systems |
| [B0031](../errors/B0031.md) | a physical quantity is assigned inside a 'show' block |
| [B0032](../errors/B0032.md) | a retired type spelling is used |
| [B0033](../errors/B0033.md) | a type's extent or capacity is not a valid compile-time integer |
| [B0034](../errors/B0034.md) | a collection type is written with the wrong number of dimensions |
| [B0035](../errors/B0035.md) | a numeric collection is given a non-numeric element type |
| [B0036](../errors/B0036.md) | a sparse storage format is unknown or not available |
| [B0037](../errors/B0037.md) | a sparse matrix is finalised from something other than a rank-2 sparse array |
| [B0038](../errors/B0038.md) | a sparse array, an assembly buffer, is used as a finished collection |
| [B0039](../errors/B0039.md) | the structure of a finalised sparse matrix is changed |
| [B0040](../errors/B0040.md) | a set element or assoc key type cannot be hashed |
| [B0041](../errors/B0041.md) | a collection with a runtime extent is stored inside an aggregate |
| [B0042](../errors/B0042.md) | a view slices a source or axes it cannot |
| [B0043](../errors/B0043.md) | a string slice is malformed |
| [B0044](../errors/B0044.md) | a reference could outlive its referent |
| [B0045](../errors/B0045.md) | a reference to a reference is written |
| [B0046](../errors/B0046.md) | a reference binding has no initializer |
| [B0047](../errors/B0047.md) | a view parameter is declared 'own' |
| [B0048](../errors/B0048.md) | a reference is taken into an element of a reallocating collection |
| [B0049](../errors/B0049.md) | an immutable binding is written |
| [B0050](../errors/B0050.md) | an immutable parameter is written |
| [B0051](../errors/B0051.md) | the target of an assignment or reference cannot be written |
| [B0052](../errors/B0052.md) | a mutable foreach alias is taken over values with no writable slot |
| [B0053](../errors/B0053.md) | a collection is changed while it is being iterated |
| [B0054](../errors/B0054.md) | an argument the call writes is passed without 'ref' |
| [B0055](../errors/B0055.md) | an argument the call only reads is marked 'ref' |
| [B0056](../errors/B0056.md) | a call has the wrong number of arguments |
| [B0057](../errors/B0057.md) | a builtin is given an argument of a kind it does not accept |
| [B0058](../errors/B0058.md) | a value that is not a function is called |
| [B0059](../errors/B0059.md) | a name is used before it is declared |
| [B0060](../errors/B0060.md) | a value that is not iterable is iterated |
| [B0061](../errors/B0061.md) | a range is used outside the source of a 'for' loop |
| [B0062](../errors/B0062.md) | a foreach names the wrong number of index bindings |
| [B0063](../errors/B0063.md) | a name is not declared, or not in scope as written |
| [B0064](../errors/B0064.md) | a name private to a module is used outside it |
| [B0065](../errors/B0065.md) | a value has no member of this name |
| [B0066](../errors/B0066.md) | a method is used as a property, or a property is called |
| [B0067](../errors/B0067.md) | a subscript does not fit the value it indexes |
| [B0068](../errors/B0068.md) | a name is declared twice in one scope |
| [B0069](../errors/B0069.md) | an inner declaration hides an outer one |
| [B0070](../errors/B0070.md) | a reserved builtin name is redeclared or bound |
| [B0071](../errors/B0071.md) | a value name conflicts with a module alias |
| [B0072](../errors/B0072.md) | a function that returns a value can end without returning one |
| [B0073](../errors/B0073.md) | a 'return' statement stands outside a function |
| [B0074](../errors/B0074.md) | a function's local frame exceeds the target's storage limit |
| [B0075](../errors/B0075.md) | a variant inspection names a value or alternative that is not a variant's |
| [B0076](../errors/B0076.md) | a match mixes arm forms or repeats an arm |
| [B0077](../errors/B0077.md) | a match does not cover every variant alternative |
| [B0078](../errors/B0078.md) | a binding's target count does not match the values it unpacks |
| [B0079](../errors/B0079.md) | an imported module is not found |
| [B0080](../errors/B0080.md) | a module declares a name that does not match its import path |
| [B0081](../errors/B0081.md) | two modules of one program share a file name |
| [B0082](../errors/B0082.md) | a module has statements at its top level |
| [B0083](../errors/B0083.md) | a declaration that belongs at the top level is written inside a block |
| [B0084](../errors/B0084.md) | an I/O mode or delimiter is not one of the literal strings it accepts |
| [B0085](../errors/B0085.md) | a value cannot be transferred through a file |
| [B0086](../errors/B0086.md) | a status result is discarded |
| [B0087](../errors/B0087.md) | an unknown symbolic operator is used |
| [B0088](../errors/B0088.md) | a symbolic operator's parameters do not match its signature |
| [B0089](../errors/B0089.md) | a symbolic operator's variable list is malformed |
| [B0090](../errors/B0090.md) | a rewrite rule is malformed |
| [B0091](../errors/B0091.md) | an '@select' condition is malformed, or none holds |
| [B0092](../errors/B0092.md) | a symbolic expression is defined in terms of itself |
| [B0093](../errors/B0093.md) | a symbolic expression with formals is used as a plain symbol |
| [B0094](../errors/B0094.md) | a listing index is not valid |
| [B0095](../errors/B0095.md) | an operator has no symbolic meaning |
| [B0096](../errors/B0096.md) | a compile-time string is used where it has no meaning |
| [B0097](../errors/B0097.md) | a symbolic operator stands where its result cannot be used |
| [B0098](../errors/B0098.md) | a compile-time listing exceeds its size limit |
| [B0099](../errors/B0099.md) | a units rendering is given an operand with no physical quantity type |
| [B0100](../errors/B0100.md) | an '@log' is misplaced or misconfigured |
| [B0101](../errors/B0101.md) | an '@save' cannot write its file |
| [B0102](../errors/B0102.md) | an '@load' file does not hold a valid saved expression |
| [B0103](../errors/B0103.md) | '@dimcheck' cannot prove that operands share a dimension |
| [B0104](../errors/B0104.md) | an operation is unavailable inside '@dimcheck' |
| [B0105](../errors/B0105.md) | a symbolic operation has no result for this input |
| [B0106](../errors/B0106.md) | an '@init' does not fold to a compile-time value |
| [B0107](../errors/B0107.md) | a symbolic result is non-finite |
| [B0108](../errors/B0108.md) | a compile-time listing has no runtime type |
| [B0109](../errors/B0109.md) | a symbolic expression's body rejects these arguments |
| [B0110](../errors/B0110.md) | a floating-point literal is larger than the largest float |
| [B0111](../errors/B0111.md) | an argument is named in a call that is not a record construction |

A code that is not in this table has no page.

## Keywords that read like names

`at`, `show`, `variant`, `unit` and `bigint` are keywords, so a declaration
such as `let at: int = 0;` is refused with "'at' is a keyword and cannot be
used as a name". Choose another name: `pos` or `index` for `at`, `report` for
`show`, `kind` for `variant`, `unit_name` for `unit`, and `big` for `bigint`.
The [language guide](../overview/buchar_ai_guide.md) lists every keyword.

## When a message surprises you

Read the first source-located error first; later errors may be consequences.
Then reduce the expression while preserving its type, shape, and dimension.
The [language guide](../overview/buchar_ai_guide.md) is the syntax authority,
and [current limits](current_limits.md) separates a refused spelling from an
unsupported capability.
