;;; buchar-mode.el --- Major mode for BUCHAR source files -*- lexical-binding: t; -*-
;; SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
;; SPDX-License-Identifier: MIT

;; Copyright (C) 2025-2026 Pavel Mokry
;; Author: Pavel Mokry
;; Version: 0.2.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: languages
;; URL: https://github.com/buchar-lang/buchar

;; Permission is hereby granted, free of charge, to any person obtaining a copy
;; of this software and associated documentation files (the "Software"), to deal
;; in the Software without restriction, including without limitation the rights
;; to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
;; copies of the Software, and to permit persons to whom the Software is
;; furnished to do so, subject to the following conditions:
;;
;; The above copyright notice and this permission notice shall be included in
;; all copies or substantial portions of the Software.
;;
;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
;; AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
;; LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
;; OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
;; SOFTWARE.

;;; Commentary:

;; `buchar-mode' provides lexical highlighting, comments, file detection, and
;; indentation for BUCHAR .bu and .buex files.  The compiler grammar remains
;; authoritative; this mode deliberately performs no semantic analysis.

;;; Code:

(require 'compile)

(defgroup buchar nil
  "Editing BUCHAR source files."
  :group 'languages)

(defcustom buchar-indent-offset 4
  "Number of columns used for one BUCHAR block level."
  :type 'integer
  :safe #'integerp
  :group 'buchar)

(defcustom buchar-compiler "buchar"
  "BUCHAR compiler executable used by `buchar-compile'."
  :type 'file
  :group 'buchar)

(defcustom buchar-compile-output-directory "out/buchar"
  "Artifact directory passed to `buchar compile'.
Relative paths are resolved from `default-directory'."
  :type 'string
  :group 'buchar)

(defconst buchar--compilation-error-regexp
  "^\\(.+\\):\\([0-9]+\\):\\([0-9]+\\): \\(?:error\\(?:\\[[A-Z][0-9]\\{4\\}\\]\\)?\\|\\(warning\\)\\|\\(note\\)\\): \\(.*\\)$"
  "Regexp for BUCHAR's file:line:column diagnostic contract.
An error may carry a stable code, as in `error[B0001]:'.")

(add-to-list 'compilation-error-regexp-alist-alist
             `(buchar ,buchar--compilation-error-regexp 1 2 3 (4 . 5)))
(add-to-list 'compilation-error-regexp-alist 'buchar)

(defconst buchar--declarations
  '("let" "var" "def" "type" "record" "enum" "module" "import"
    "basedim" "dim" "unit" "prefix" "using" "rules" "rule"
    "initialization" "finalization" "expr" "derive" "ref" "own"))

(defconst buchar--keywords
  '("if" "else" "while" "for" "in" "where" "at" "return" "match"
    "case" "break" "continue" "with" "rebase" "show" "and" "or"
    "nand" "xor" "not" "shl" "shr" "is" "as"))

(defconst buchar--types
  '("bool" "void" "int" "int8" "int16" "int32" "int64" "uint8"
    "uint16" "uint32" "uint64" "float" "complex" "bigint" "char" "variant" "string"
    "str" "tuple" "array" "dynarray" "vector" "matrix" "sparsearray"
    "sparsematrix" "view" "list" "set" "assoc" "quantity" "file"
    "binwriter" "binreader" "textwriter" "textreader" "direct_analysis"
    "direct_factor"))

(defconst buchar--builtins
  '("print" "input" "real" "imag" "conj" "arg" "abs2" "len" "concat"
    "copy" "pos" "insert" "delete" "sqrt" "sin" "cos" "tan" "asin"
    "acos" "atan" "atan2" "exp" "ln" "log2" "log10" "expm1" "log1p"
    "abs" "min" "max" "round" "floor" "ceil" "trunc" "ord" "chr" "pred"
    "succ" "dot" "outer" "norm" "transpose" "adjoint" "axpy"
    "hadamard" "scale_into" "divide_into" "fill_into" "copy_into"
    "hadamard_into" "spmv_into" "spmv_transpose_into"
    "sptrsv_lower_into" "sptrsv_unit_lower_into" "sptrsv_diagonal_into"
    "sptrsv_upper_into" "sptrsv_lower_transpose_into"
    "sptrsv_unit_lower_transpose_into" "sptrsv_diagonal_transpose_into"
    "sptrsv_upper_transpose_into" "ilu0_into" "ic0_into" "ilu0_apply_into"
    "ic0_apply_into" "permute_rows" "permute_columns" "inverse_permutation"
    "scale_rows" "scale_columns" "direct_analyze_into" "direct_factor_into"
    "direct_solve_into" "direct_release" "axpby_into" "sum" "minimum"
    "maximum" "swap" "sqrt_into" "abs_into" "floor_into" "ceil_into"
    "sin_into" "cos_into" "tan_into" "asin_into" "acos_into" "atan_into"
    "exp_into" "ln_into" "log10_into" "expm1_into" "log1p_into" "open"
    "exists" "remove" "savebin" "loadbin" "savetxt" "loadtxt" "range" "now"
    "cycles" "unix_ms" "argc" "argv"))

(defconst buchar--constants
  '("true" "false" "pi" "e" "I" "csr" "io_success" "io_not_found"
    "io_permission" "io_exists" "io_closed" "io_invalid" "io_full"
    "io_device" "io_format" "dfc_llt" "dfc_ldlt" "dfc_lu" "dfc_qr"
    "dfp_native" "dfp_dense_reference" "dfp_auto"
    "dfp_external_required"))

(defconst buchar-font-lock-keywords
  `((,(regexp-opt buchar--declarations 'symbols) . font-lock-keyword-face)
    (,(regexp-opt buchar--keywords 'symbols) . font-lock-keyword-face)
    (,(regexp-opt buchar--types 'symbols) . font-lock-type-face)
    (,(regexp-opt buchar--builtins 'symbols) . font-lock-builtin-face)
    (,(regexp-opt buchar--constants 'symbols) . font-lock-constant-face)
    ("'\\(?:\\\\.\\|[^']\\)'" . font-lock-constant-face)
    ("@[A-Za-z_][A-Za-z0-9_]*" . font-lock-preprocessor-face)
    ("\\_<def\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-function-name-face)
    ("\\_<\\(?:expr\\|derive\\)\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-function-name-face)
    ("\\_<type\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-type-face)
    ("\\.\\([A-Za-z_][A-Za-z0-9_]*\\)\\s-*[(]"
     1 font-lock-function-name-face)
    ("\\_<\\([A-Za-z_][A-Za-z0-9_]*\\)\\_>\\s-*[(]"
     1 font-lock-function-name-face)
    ("\\_<\\(?:[0-9]+\\(?:\\.[0-9]*\\)?\\|\\.[0-9]+\\)\\(?:[eE][+-]?[0-9]+\\)?\\_>"
     . font-lock-constant-face)))

(defvar buchar-mode-syntax-table
  (let ((table (make-syntax-table)))
    (modify-syntax-entry ?_ "w" table)
    (modify-syntax-entry ?# "<" table)
    (modify-syntax-entry ?\n ">" table)
    (modify-syntax-entry ?/ ". 14bn" table)
    (modify-syntax-entry ?* ". 23bn" table)
    (modify-syntax-entry ?\" "\"" table)
    (modify-syntax-entry ?' "." table)
    (modify-syntax-entry ?\\ "\\" table)
    table)
  "Syntax table used by `buchar-mode'.")

(defun buchar--previous-code-line ()
  "Move to the previous nonblank, non-comment-only line.
Return non-nil when one exists."
  (let ((found nil))
    (while (and (not found) (zerop (forward-line -1)))
      (back-to-indentation)
      (unless (or (eolp) (looking-at-p "#"))
        (setq found t)))
    found))

(defun buchar-calculate-indentation ()
  "Return the indentation appropriate for the current BUCHAR line."
  (save-excursion
    (beginning-of-line)
    (let ((closing (looking-at-p "[ \t]*\\(?:::\\|else\\_>\\|case\\_>\\)"))
          (amount 0))
      (when (buchar--previous-code-line)
        (setq amount (current-indentation))
        (end-of-line)
        (when (re-search-backward ":[ \t]*\\(?:#.*\\)?$" (line-beginning-position) t)
          (setq amount (+ amount buchar-indent-offset))))
      (when closing
        (setq amount (- amount buchar-indent-offset)))
      (max amount 0))))

(defun buchar-indent-line ()
  "Indent the current line according to BUCHAR block punctuation."
  (interactive)
  (let ((column (- (current-column) (current-indentation)))
        (amount (buchar-calculate-indentation)))
    (indent-line-to amount)
    (when (> column 0)
      (move-to-column (+ amount column)))))

(defun buchar-compile ()
  "Save and compile the current BUCHAR file into the configured output directory."
  (interactive)
  (unless buffer-file-name
    (user-error "Save the BUCHAR buffer before compiling it"))
  (save-buffer)
  (let ((command
         (mapconcat #'identity
                    (list (shell-quote-argument buchar-compiler)
                          "compile" "--emit" "ll" "-o"
                          (shell-quote-argument buchar-compile-output-directory)
                          (shell-quote-argument buffer-file-name))
                    " ")))
    (compilation-start command 'compilation-mode
                       (lambda (_) "*BUCHAR compilation*"))))

;;;###autoload
(define-derived-mode buchar-mode prog-mode "BUCHAR"
  "Major mode for editing BUCHAR source and symbolic-expression files."
  :syntax-table buchar-mode-syntax-table
  (setq-local font-lock-defaults '(buchar-font-lock-keywords))
  (setq-local comment-start "# ")
  (setq-local comment-end "")
  (setq-local comment-start-skip "#+[ \t]*")
  (setq-local indent-line-function #'buchar-indent-line))

;;;###autoload
(add-to-list 'auto-mode-alist '("\\.bu\\'" . buchar-mode))

;;;###autoload
(add-to-list 'auto-mode-alist '("\\.buex\\'" . buchar-mode))

(provide 'buchar-mode)

;;; buchar-mode.el ends here
