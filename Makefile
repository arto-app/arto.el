EMACS ?= emacs

.PHONY: test lint clean

test:
	$(EMACS) -batch -L . -l test/arto-test.el -f ert-run-tests-batch-and-exit

lint:
	$(EMACS) -batch -L . --eval '(setq byte-compile-error-on-warn t)' -f batch-byte-compile arto.el

clean:
	rm -f *.elc
