;;; arto.el --- Open Markdown files in Arto -*- lexical-binding: t; -*-

;; Copyright 2026 Alisue <lambdalisue@gmail.com>

;; Author: Alisue <lambdalisue@gmail.com>
;; URL: https://github.com/arto-app/arto.el
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: tools, markdown

;; This file is not part of GNU Emacs.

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

;; arto.el is an Emacs package to open Markdown files in Arto (v0.15.0+),
;; a native macOS Markdown reader application.
;;
;; https://github.com/arto-app
;;
;; Usage:
;;   M-x arto-open       Open the current file in Arto
;;   M-x arto-version    Show the version of the Arto executable

;;; Code:

(defgroup arto nil
  "Open Markdown files in Arto."
  :group 'tools
  :prefix "arto-")

(defcustom arto-path "/Applications/Arto.app"
  "Path to the Arto application bundle.
The plugin resolves the executable as:
  {arto-path}/Contents/MacOS/arto"
  :type 'directory
  :group 'arto)

(defun arto--executable ()
  "Return the path to the Arto executable, or nil if not found."
  (let ((exe (expand-file-name "Contents/MacOS/arto" arto-path)))
    (if (file-executable-p exe)
        exe
      (message "[arto] Executable not found: %s" exe)
      nil)))

(defun arto--resolve-paths (paths)
  "Resolve PATHS to absolute file paths.
If PATHS is empty, use the current buffer's file.
Return a list of expanded paths, or nil with a warning."
  (if paths
      (mapcar #'expand-file-name paths)
    (let ((file (buffer-file-name)))
      (if file
          (list file)
        (message "[arto] No file to open")
        nil))))

(defun arto--start (exe path)
  "Start Arto EXE with PATH as an asynchronous process."
  (let ((proc (start-process "arto" nil exe path)))
    (set-process-query-on-exit-flag proc nil)))

;;;###autoload
(defun arto-open (&rest paths)
  "Open one or more files in Arto.
If called interactively with a prefix argument, prompt for a file.
Otherwise, open the current buffer's file.
When called from Lisp, PATHS is a list of file paths to open."
  (interactive
   (when current-prefix-arg
     (list (read-file-name "Open in Arto: "))))
  (when-let ((exe (arto--executable)))
    (when-let ((resolved (arto--resolve-paths paths)))
      (dolist (path resolved)
        (arto--start exe path)))))

;;;###autoload
(defun arto-version ()
  "Display the version of the Arto executable."
  (interactive)
  (when-let ((exe (arto--executable)))
    (message "%s" (string-trim (shell-command-to-string
                                (concat exe " --version"))))))

(provide 'arto)
;;; arto.el ends here
