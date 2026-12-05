;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(grep-command "rg --vimgrep -. -G .git -G node_modules ")
 '(grep-find-command
   "find . -type f -print0 | xargs -0 grep --color=auto -nH --null -e ")
 '(next-screen-context-lines 10)
 '(scroll-margin 8)
 '(scroll-preserve-screen-position 1)
 '(warning-suppress-log-types
   '((files missing-lexbind-cookie
            "~/.config/emacs/elpaca/builds/naysayer-theme/naysayer-theme.el")))
 '(whitespace-style
   '(face trailing tabs spaces lines newline missing-newline-at-eof empty
          indentation space-after-tab space-before-tab space-mark
          tab-mark)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(font-lock-constant-face ((t (:inherit my-number-face))))
 '(font-lock-number-face ((t (:inherit my-number-face)))))
