;;; arto-test.el --- Tests for arto.el -*- lexical-binding: t; -*-

;;; Commentary:

;; ERT tests for arto.el.

;;; Code:

(require 'ert)
(require 'arto)

;;; Loading

(ert-deftest arto-test-feature-provided ()
  "The `arto' feature should be provided."
  (should (featurep 'arto)))

;;; Commands

(ert-deftest arto-test-arto-open-is-command ()
  "`arto-open' should be an interactive command."
  (should (commandp #'arto-open)))

(ert-deftest arto-test-arto-version-is-command ()
  "`arto-version' should be an interactive command."
  (should (commandp #'arto-version)))

;;; Configuration

(ert-deftest arto-test-default-arto-path ()
  "Default `arto-path' should be /Applications/Arto.app."
  (should (equal (default-value 'arto-path) "/Applications/Arto.app")))

;;; Graceful error handling

(ert-deftest arto-test-open-missing-executable ()
  "`arto-open' should not signal an error when executable is missing."
  (let ((arto-path "/nonexistent/path"))
    (should-not (arto-open))
    (should-not (arto-open "foo.md"))
    (should-not (arto-open "foo.md" "bar.md"))))

(ert-deftest arto-test-version-missing-executable ()
  "`arto-version' should not signal an error when executable is missing."
  (let ((arto-path "/nonexistent/path"))
    (should-not (arto-version))))

(ert-deftest arto-test-open-unnamed-buffer ()
  "`arto-open' should not signal an error on an unnamed buffer."
  (let ((arto-path "/nonexistent/path"))
    (with-temp-buffer
      (should-not (arto-open)))))

;;; Internal functions

(ert-deftest arto-test-executable-returns-nil-for-missing ()
  "`arto--executable' should return nil when executable is missing."
  (let ((arto-path "/nonexistent/path"))
    (should-not (arto--executable))))

(ert-deftest arto-test-resolve-paths-with-args ()
  "`arto--resolve-paths' should expand given paths."
  (let ((result (arto--resolve-paths '("~/foo.md"))))
    (should (equal result (list (expand-file-name "~/foo.md"))))))

(ert-deftest arto-test-resolve-paths-without-args-uses-buffer-file ()
  "`arto--resolve-paths' should use buffer file when no args given."
  (let ((buf (find-file-noselect (expand-file-name "test-file.md"
                                                    temporary-file-directory))))
    (unwind-protect
        (with-current-buffer buf
          (let ((result (arto--resolve-paths nil)))
            (should (equal result (list (buffer-file-name))))))
      (kill-buffer buf))))

(ert-deftest arto-test-resolve-paths-without-args-no-file ()
  "`arto--resolve-paths' should return nil on unnamed buffer."
  (with-temp-buffer
    (should-not (arto--resolve-paths nil))))

;;; arto-test.el ends here
