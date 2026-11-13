;;; check_buchar_emacs.el --- Batch checks for buchar-mode -*- lexical-binding: t; -*-

;; This file is part of the Buchar and Bucle Project.
;; SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
;; SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
;; BUCLE tests

(require 'ert)

(let* ((test-dir (file-name-directory (or load-file-name buffer-file-name)))
       (root (expand-file-name "../.." test-dir)))
  (add-to-list 'load-path (expand-file-name "editors/emacs" root))
  (load "buchar-mode")

  (defun buchar-test--fixture (name)
    "Return the absolute path of editor fixture NAME."
    (expand-file-name (concat "editors/buchar/fixtures/" name) root)))

(defun buchar-test--face-at (text)
  "Return the Font Lock face at the start of TEXT."
  (goto-char (point-min))
  (search-forward text)
  (get-text-property (- (point) (length text)) 'face))

(ert-deftest buchar-mode-runtime-fixture ()
  (with-current-buffer (find-file-noselect (buchar-test--fixture "lexical.bu"))
    (unwind-protect
        (progn
          (should (eq major-mode 'buchar-mode))
          (should (equal comment-start "# "))
          (should (eq indent-line-function 'buchar-indent-line))
          (font-lock-ensure)
          (should (eq (buchar-test--face-at "let escaped")
                      'font-lock-keyword-face))
          (should (eq (buchar-test--face-at "\"line")
                      'font-lock-string-face))
          (should (eq (buchar-test--face-at "char =")
                      'font-lock-type-face))
          (should (eq (buchar-test--face-at "bigint =")
                      'font-lock-type-face))
          (should (eq (buchar-test--face-at "'B'")
                      'font-lock-constant-face))
          (should (eq (buchar-test--face-at "chr(ord")
                      'font-lock-builtin-face))
          (should (eq (buchar-test--face-at "print(length_squared")
                      'font-lock-builtin-face))
          (should (eq (buchar-test--face-at "scale_into(values")
                      'font-lock-builtin-face))
          (should (eq (buchar-test--face-at "xor")
                      'font-lock-keyword-face))
          (should (eq (buchar-test--face-at "@d[wrt")
                      'font-lock-preprocessor-face))
          (goto-char (point-min))
          (search-forward "Nested block comment")
          (should (nth 4 (syntax-ppss)))
          (search-forward "import physics")
          (should-not (nth 4 (syntax-ppss))))
      (kill-buffer (current-buffer)))))

(ert-deftest buchar-mode-symbolic-fixture ()
  (with-current-buffer (find-file-noselect (buchar-test--fixture "symbolic.buex"))
    (unwind-protect
        (progn
          (should (eq major-mode 'buchar-mode))
          (font-lock-ensure)
          (should (eq (buchar-test--face-at "expr derivative")
                      'font-lock-keyword-face))
          (should (eq (buchar-test--face-at "@generic_editor_operator")
                      'font-lock-preprocessor-face)))
      (kill-buffer (current-buffer)))))

(ert-deftest buchar-mode-indentation ()
  (with-temp-buffer
    (insert "if true:\nprint(\"yes\");\n::\n")
    (buchar-mode)
    (indent-region (point-min) (point-max))
    (goto-char (point-min))
    (should (= (current-indentation) 0))
    (forward-line 1)
    (should (= (current-indentation) buchar-indent-offset))
    (forward-line 1)
    (should (= (current-indentation) 0))))

(ert-deftest buchar-mode-compilation-diagnostic ()
  (let ((diagnostic
         "C:/work/physics/main.bu:11:17: error: cannot add/subtract: axis 0 has extent 3 on the left and 2 on the right"))
    (should (string-match buchar--compilation-error-regexp diagnostic))
    (should (equal (match-string 1 diagnostic) "C:/work/physics/main.bu"))
    (should (equal (match-string 2 diagnostic) "11"))
    (should (equal (match-string 3 diagnostic) "17"))
    (should-not (match-string 4 diagnostic))
    (should-not (match-string 5 diagnostic))
    (should (equal (match-string 6 diagnostic)
                   "cannot add/subtract: axis 0 has extent 3 on the left and 2 on the right")))
  ;; A coded diagnostic, `error[B0001]:', matches as well (BUCLE/DIAG-CODE-1).
  (let ((coded
         "C:/work/physics/main.bu:10:13: error[B0001]: function declared to return 'void' cannot return a value"))
    (should (string-match buchar--compilation-error-regexp coded))
    (should (equal (match-string 1 coded) "C:/work/physics/main.bu"))
    (should (equal (match-string 2 coded) "10"))
    (should (equal (match-string 3 coded) "13"))
    (should-not (match-string 4 coded))
    (should-not (match-string 5 coded))
    (should (equal (match-string 6 coded)
                   "function declared to return 'void' cannot return a value")))
  (should (assq 'buchar compilation-error-regexp-alist-alist))
  (should (memq 'buchar compilation-error-regexp-alist))
  (should (commandp 'buchar-compile)))

(ert-run-tests-batch-and-exit)

;;; check_buchar_emacs.el ends here
