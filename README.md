# arto.el

An Emacs package to open Markdown files in [Arto](https://github.com/arto-app), a native macOS Markdown reader.

## Requirements

- Emacs 27.1+
- [Arto.app](https://github.com/arto-app) v0.15.0+ installed at `/Applications/Arto.app` (configurable)

## Installation

### package-vc (Emacs 29+)

```elisp
(package-vc-install "https://github.com/arto-app/arto.el")
```

### use-package with vc (Emacs 30+)

```elisp
(use-package arto
  :vc (:url "https://github.com/arto-app/arto.el"))
```

### Manual

Clone this repository and add it to your `load-path`:

```elisp
(add-to-list 'load-path "/path/to/arto.el")
(require 'arto)
```

## Usage

### Commands

| Command        | Description                             |
| -------------- | --------------------------------------- |
| `M-x arto-open`    | Open the current file in Arto           |
| `C-u M-x arto-open` | Prompt for a file to open in Arto      |
| `M-x arto-version` | Show the version of the Arto executable |

### Configuration

```elisp
;; Path to the Arto application bundle (default: "/Applications/Arto.app")
(setq arto-path "/Applications/Arto.app")
```

Or with `use-package`:

```elisp
(use-package arto
  :custom
  (arto-path "/Applications/Arto.app"))
```

## License

MIT
