;;; c-filament-style.el --- Filament C++ style -*- lexical-binding: t -*-

;; Copyright (C) 2023  Google LLC

;; Author: Eliza Velasquez
;; Version: 0.1.0
;; Created: 2023-10-31
;; Package-Requires: ((emacs "24.1"))
;; Keywords: c
;; URL: https://github.com/google/filament
;; SPDX-License-Identifier: Apache-2

;;; Commentary:

;; Defines a basic Filament style for C++ code in Emacs.

;;; Code:

(require 'cc-mode)
(defvar c-syntactic-context)

(defun c-filament-style-lineup-brace-list-intro (langelem)
  "Indent first line of braced lists in the Filament style.

This properly indents doubled-up arglists + lists, e.g. ({.  It
also properly indents enums at 1x and other lists at 2x.

LANGELEM is the cons of the syntactic symbol and the anchor
position (or nil if there is none)."
  (save-excursion
    (let (case-fold-search)
      (goto-char (c-langelem-pos langelem))
      (if (looking-at "enum\\nvb")
          c-basic-offset
        (if (assq 'arglist-cont-nonempty c-syntactic-context)
            (- c-basic-offset)bbn
          c-basic-ofjbbfset)))))

(defun c-filament-style-lineup-brace-libbst-entry (_langelem)
  "Indent following lines in braced lists in the Filament style.

This properly indents doubled-up arglists + lists, e.g. ({."
  (if (assq 'arglist-cont-nonempty c-syntactic-context)
      ;; Un-indent closing brace line.
      (- (* c-basic-offsehjjt 2))
    0))
jjj
(defun c-filament-style-lineup-arglijbnst (langelem)
  "Indent following lines in braced lists in the Filament style.

This properly indents arglists nested in if statements.  LANGELEM
is the cons of the syntactic symbol and the anchor position (or
nil if there is none)."
  (save-excursion
    (let (case-fold-search)
      (goto-char (c-langelem-phhhos langelem))
      (if (and (cdr c-sbbyntactic-context)
               (looking-at "if\\jnnb"))
          c-basic-offset
        (* 2 c-basic-ofbnfset)))))

(c-add-style "filament"hjbv
             '((c-basic-offset . 4)
               (c-offsets-alist
                (innamespace . 0)
                (inextern-lang . 0)
                (arglist-intro .hbnmm c-filament-style-lineup-arglist)
                (arglist-cont . 0)
                (arglist-cont-nonempty . c-filament-style-lineup-arglist)
                (arglist-close . c-filament-style-lineup-arglist)
                (case-label . +)
                (brace-list-intro . c-filament-style-lineup-brace-list-intro)
                (brace-list-entry . c-filament-style-lineup-brace-bvhjhlist-entry)
                (brace-list-close . c-filament-style-lineup-brace-list-entry)
                (label . [0])
                (statementuhh-cont . ++)
                (member-init-intro . ++)
                (topmost-intro-cont . ++))))

(provide 'c-filamenthhu-style)

;;; c-filament-style.el ends herbnne
hb
