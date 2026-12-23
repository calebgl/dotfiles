;;; init.el --- -*- lexical-binding: t; no-byte-compile: t; -*-

;; (set-frame-font "UbuntuMono Nerd Font-16.5" t t)
;; (set-frame-font "Iosevka Nerd Font Mono-16.5" t t)

(with-eval-after-load 'warnings
  (add-to-list 'warning-suppress-log-types
               '(files missing-lexbind-cookie)))

(when (eq system-type 'windows-nt)
  (setq shell-file-name "pwsh.exe")
  (setq shell-command-switch "-Command"))

(setq inhibit-startup-message t)

(setq default-directory "~/")
(setq user-emacs-directory "~/.config/emacs/")
(setq custom-file "~/.config/emacs/custom.el")

(global-eldoc-mode -1)
(fringe-mode -1)
(column-number-mode 1)
(windmove-default-keybindings)

(setq-default tab-width 4)
(setq-default indent-tabs-mode nil)
(setq-default truncate-lines t)
(setq-default word-wrap nil)

(setq-default compilation-scroll-output t)

(setq scroll-conservatively 101)
(setq view-read-only t)

(setopt use-short-answers t)

(make-directory "~/.local/share/emacs/auto-save/" t)
(make-directory "~/.local/share/emacs/backups/" t)
(setq backup-directory-alist '(("." . "~/.local/share/emacs/backups/")))
(setq auto-save-file-name-transforms '((".*" "~/.local/share/emacs/auto-save/" t)))

(setq dired-listing-switches "-lAh --group-directories-first")
(setq-default dired-dwim-target t)

(set-fontset-font t 'emoji (font-spec :family "Segoe UI Symbol") nil 'prepend)

(setq display-line-numbers-width-start t)
(setq display-line-numbers-grow-only t)
(global-display-line-numbers-mode)

(add-hook 'display-line-numbers-mode-hook
          (lambda ()
            (setq display-line-numbers 'relative)))

;;; c-mode
(setq-default c-basic-offset 4)

(add-hook 'c-mode-hook
          (lambda ()
            (interactive)
            (c-toggle-comment-style -1)))

;;; font-faces
(defconst number-hex-rx (rx symbol-start "0" (any "xX") (+ hex-digit)))
(defconst number-binary-rx (rx symbol-start "0" (any "bB") (+ (any "01"))))
(defconst number-rx
  (rx symbol-start
      (opt (any "-+"))
      (group (and (+ digit) (opt (and (any "eE") (opt (any "-+")) (+ digit))))
             (opt (and (any "_" "A-Z" "a-z") (* (any "_" "A-Z" "a-z" "0-9")))))
      symbol-end))

(add-hook 'prog-mode-hook
          (lambda ()
            (font-lock-add-keywords
             nil
             `((,number-rx        . (1 'font-lock-number-face))
               (,number-binary-rx . 'font-lock-number-face)
               (,number-hex-rx    . 'font-lock-number-face)))))

;;; elpaca
(load-file "~/.config/emacs/elpaca.el")

(elpaca elpaca-use-package
  (elpaca-use-package-mode))

(elpaca-wait)

(add-hook 'elpaca-after-init-hook (lambda () (load custom-file 'noerror) ))

;;; packages
(use-package jai-mode
  :ensure nil
  :load-path "~/.config/emacs/local/"
  :mode "\\.jai\\'"
  :hook (jai-mode . my/setup-whitespace-handling))

(use-package odin-mode
  :ensure nil
  :load-path "~/.config/emacs/local/"
  :mode "\\.odin\\'"
  :hook ((odin-mode . my/setup-whitespace-handling)))

(use-package simpc-mode
  :ensure nil
  :load-path "~/.config/emacs/local/"
  :config
  (add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))
  (add-to-list 'auto-mode-alist '("\\.[b]\\'" . simpc-mode))
  (add-hook 'simpc-mode-hook 'my/setup-whitespace-handling))

(use-package lua-mode
  :ensure t
  :hook ((lua-mode-hook . my/setup-whitespace-handling)
         (lua-mode-hook . (lambda () (setq indent-tabs-mode t)))))

(use-package emacs-lisp-mode
  :ensure nil
  :hook ((emacs-lisp-mode . my/setup-whitespace-handling)))

(use-package naysayer-theme
  :ensure (naysayer-theme :host github :repo "calebgl/naysayer-theme.el" )
  :config
  (load-theme 'naysayer t))

(use-package corfu
  :ensure t
  :custom
  (corfu-quit-no-match 'separator)

  :bind
  (:map corfu-map ("C-y" . corfu-complete))

  :init
  (global-corfu-mode)

  ;; :config
  ;;  (setq global-corfu-minibuffer
  ;;	(lambda ()
  ;;         (not (or (bound-and-true-p mct--active)
  ;;                  (bound-and-true-p vertico--input)
  ;;                  (eq (current-local-map) read-passwd-map))))))
  )

(use-package orderless
  :ensure t
  :custom
  (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil)
  (completion-pcm-leading-wildcard t))

(use-package magit
  :ensure t
  :after cl-lib
  :config
  (keymap-global-set "C-c m s" 'magit-status)
  (keymap-global-set "C-c m l" 'magit-log)
  (setq magit-keep-region-overlay t)
  (setq magit-auto-revert-mode nil))

(use-package multiple-cursors
  :ensure t
  :config
  (keymap-global-set "C-S-c C-S-c" 'mc/edit-lines)
  (keymap-global-set "C->"         'mc/mark-next-like-this)
  (keymap-global-set "C-<"         'mc/mark-previous-like-this)
  (keymap-global-set "C-c C-<"     'mc/mark-all-like-this)
  (keymap-global-set "C-."         'mc/mark-all-in-region-regexp))

(use-package ghostel
  :ensure t)

(use-package emacs
  :custom
  ;; vertico
  (context-menu-mode t)
  (enable-recursive-minibuffers t)
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt))

  ;; corfu
  (tab-always-indent 'complete))

(use-package man
  :ensure nil
  :config
  (require 'ansi-osc)
  (defun my/man-apply-osc (&rest _)
    (let ((ansi-osc-handlers '(("8" . ansi-osc-hyperlink-handler))))
      (ansi-osc-apply-on-region (point-min) (point-max))))
  (advice-add 'Man-fontify-manpage :before #'my/man-apply-osc))

;;; personal functions
(defun my/open-personal-config ()
  "Open personal config."
  (interactive)
  (find-file user-init-file))

(defun my/reload-personal-config ()
  "Reload personal config."
  (interactive)
  (load-file user-init-file))

(defun my/preview-fonts ()
  "Preview fonts."
  (interactive)
  (let ((buf (get-buffer-create "*Font Preview*"))
        (fonts (sort (delete-dups (font-family-list)) #'string<)))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        (erase-buffer)
        (dolist (font fonts)
          (let ((start (point)))
            (insert (format "%s\n" font))
            (insert "int main()\n{\n    int N = 50;\n\n    // Check every number from 1 to N\n    for (int i = 1; i <= N; i++) {\n        if (isPrime(i)) {\n            printf('%d ', i);\n        }\n    }\n\n    return 0;\n}\n")
            ;; (insert "The quick brown fox jumps over the lazy dog.\n")
            (insert "0123456789 !@#$%^&*() {} []\n\n")
            (put-text-property
             start (- (point) 1)
             'face `(:family ,font :height 160))))
        (goto-char (point-min))))
    (pop-to-buffer buf)
    (message "Found %d font families" (length fonts))))

(defun my/scroll-half-screen-up ()
  "The golden ratio scroll according to me."
  (interactive)
  (condition-case nil
      (scroll-down (/ (window-height) 2))
    (beginning-of-buffer
     (goto-char (point-min)))))

(defun my/scroll-half-screen-down ()
  "The golden ratio scroll according to me."
  (interactive)
  (condition-case nil
      (scroll-up (/ (window-height) 2))
    (end-of-buffer
     (goto-char (point-max)))))

(defun my/man-osc-hyperlink (_ text)
  (when ansi-osc-hyperlink--state
    (let ((start (car ansi-osc-hyperlink--state))
          (url (cdr ansi-osc-hyperlink--state)))
      (when (string-match "\\`man:\\(.+\\)" url)
        (let ((page (match-string 1 url)))
          (make-text-button start (point)
                            'action (lambda (_) (man page))
                            'follow-link t)))))
  (setq ansi-osc-hyperlink--state
        (and (string-match ";\\(.+\\)" text)
             (cons (point-marker) (match-string-no-properties 1 text)))))

(defun my/man-apply-osc ()
  (let ((inhibit-read-only t)
        (ansi-osc-handlers '(("8" . my/man-osc-hyperlink))))
    (ansi-osc-apply-on-region (point-min) (point-max))))

(defun my/setup-whitespace-handling ()
  "Delete trailing whitespace"
  (interactive)
  ;; (whitespace-mode 1)
  (add-to-list 'write-file-functions 'delete-trailing-whitespace))

(add-hook 'comint-output-filter-functions 'comint-osc-process-output)

;;; keymaps
(keymap-global-set "C-c c o" 'my/open-personal-config)
(keymap-global-set "C-c c r" 'my/reload-personal-config)

(keymap-global-set "C-v" 'my/scroll-half-screen-down)
(keymap-global-set "M-v" 'my/scroll-half-screen-up)

(keymap-global-set "C-,"     'duplicate-dwim)
(keymap-global-set "C-x C-g" 'find-file-at-point)

; (use-package org
;   :ensure nil
;   :config
;   (setq org-log-into-drawer t)
;   (setq org-todo-keywords
;   '((sequence "TODO(t)" "STRT(s)" "WAIT(w@/!)" "|" "DONE(d!)" "CANCELLED(c@)" )))
;   (setq org-todo-keyword-faces
;   '(("TODO"	. (:foreground "Pink"		:weight bold))
;     ("DONE"	. (:foreground "PaleGreen"	:weight bold))
;     ("STRT"	. (:inherit outline-6		:weight bold))
;     ("WAIT"	. (:foreground "Yellow"		:weight bold))
;     ("CANCELED"	. (:foreground "Gray"		:weight bold)))))
;
; (use-package org-agenda
;   :ensure nil
;   :bind
;   ("C-c a" . org-agenda))
;
; (use-package org-capture
;   :ensure nil
;   :bind
;   ("C-c c" . org-capture)
;   :custom
;   (org-startup-indented t)
;   (org-log-redeadline t)
;   (org-log-reschedule t)
;   (org-default-notes-file "~/org/personal.org")
;   (org-agenda-files '("~/org/"))
;   (org-capture-templates '(("t" "Task" entry (file+headline "" "Tasks")
;               "* TODO %?\n%u\n%a")
;              ("w" "Task" entry (file+olp+datetree "~/org/work.org")
;               "* TODO %?\nSCHEDULED: %t\n" ))))
;; (setenv "GROFF_NO_SGR" "1")
