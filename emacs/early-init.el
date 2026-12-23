;;; early-init.el --- -*- lexical-binding: t; -*-

(defvar font-name "UbuntuMono Nerd Font")
(defvar font-size 175)

(when (eq system-type 'gnu/linux)
  (push '(font . "UbuntuMono Nerd Font-16.5") default-frame-alist)
  (push '(fullscreen . maximized) default-frame-alist)
  (dolist (face '(default variable-pitch fixed-pitch))
    (set-face-attribute face nil
                        :family "UbuntuMono Nerd Font"
                        :height 165)))

;; (when (eq system-type 'gnu/linux)
;;   (push '(fullscreen . maximized) default-frame-alist)
;;   (dolist (face '(default variable-pitch fixed-pitch))
;;     (set-face-attribute face nil
;;                         :family "UbuntuMono Nerd Font"
;;                         :height 165)))

(when (eq system-type 'windows-nt)
  (push '(font . "Consolas-11") default-frame-alist)
  (push '(fullscreen . maximized) default-frame-alist)
  (dolist (face '(default variable-pitch fixed-pitch))
    (set-face-attribute face nil
                        :family "Consolas"
                        :height 110)))

(push '(background-color . "#062329") default-frame-alist)
(push '(foreground-color . "#d1b897") default-frame-alist)
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

(setq frame-inhibit-implied-resize t)
(setq gc-cons-threshold most-positive-fixnum)
(setq package-enable-at-startup nil)

(advice-add #'package--ensure-init-file :override #'ignore)
