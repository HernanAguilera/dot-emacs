;;; init.el --- Configuración de Emacs multiplataforma

;; Detectar sistema operativo
(defvar is-mac (eq system-type 'darwin))
(defvar is-linux (eq system-type 'gnu/linux))

;; ============================================
;; CONFIGURACIÓN VISUAL
;; ============================================

;; Desactivar elementos GUI (solo si existen)
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; En macOS, el menu-bar se ve bien, en Linux lo quitamos
(when (and (fboundp 'menu-bar-mode) is-linux)
  (menu-bar-mode -1))

(setq inhibit-startup-screen t)
(global-display-line-numbers-mode t)
(show-paren-mode 1)

;; Fuente (ajusta según tus preferencias)
(when is-mac
  (set-face-attribute 'default nil :family "Menlo" :height 140))
(when is-linux
  (set-face-attribute 'default nil :family "Monospace" :height 110))

;; ============================================
;; COMPORTAMIENTO GENERAL
;; ============================================

;; Backups organizados
(setq backup-directory-alist '(("." . "~/.emacs.d/backups")))
(setq auto-save-file-name-transforms '((".*" "~/.emacs.d/auto-save-list/" t)))
(setq create-lockfiles nil)  ; Evita archivos .#

;; Indentación
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

;; Resaltado de sintaxis
(global-font-lock-mode t)

;; Autocompletado de paréntesis
(electric-pair-mode 1)

;; Recargar archivos cambiados externamente
(global-auto-revert-mode t)

;; Mostrar columna en modeline
(column-number-mode t)

;; ============================================
;; GESTIÓN DE PAQUETES
;; ============================================

(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
(package-initialize)

;; Instalar use-package si no está
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)  ; Siempre instalar paquetes automáticamente

;; ============================================
;; PAQUETES ESENCIALES
;; ============================================

;; Which-key: muestra atajos disponibles
(use-package which-key
  :config
  (which-key-mode))

;; Ivy/Counsel/Swiper: mejor navegación y búsqueda
(use-package ivy
  :config
  (ivy-mode 1)
  (setq ivy-use-virtual-buffers t)
  (setq enable-recursive-minibuffers t))

(use-package counsel
  :config
  (counsel-mode 1))

(use-package swiper
  :bind (("C-s" . swiper)))

;; Company: autocompletado
(use-package company
  :config
  (global-company-mode)
  (setq company-idle-delay 0.2)
  (setq company-minimum-prefix-length 1))

;; Flycheck: verificación de sintaxis
(use-package flycheck
  :config
  (global-flycheck-mode))

;; Magit: Git interface (opcional pero muy recomendado)
(use-package magit
  :bind (("C-x g" . magit-status)))

;; ============================================
;; LSP MODE (para programación)
;; ============================================

(use-package lsp-mode
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook ((python-mode . lsp)
         (rust-mode . lsp)
         (go-mode . lsp)
         (js-mode . lsp)
         (typescript-mode . lsp)
         (c-mode . lsp)
         (c++-mode . lsp)
         (java-mode . lsp)
         (lsp-mode . lsp-enable-which-key-integration))
  :commands lsp
  :config
  (setq lsp-headerline-breadcrumb-enable nil))  ; Desactiva breadcrumb si molesta

(use-package lsp-ui
  :commands lsp-ui-mode
  :config
  (setq lsp-ui-doc-enable t)
  (setq lsp-ui-doc-position 'at-point))

;; ============================================
;; CONFIGURACIÓN ESPECÍFICA POR SO
;; ============================================

(when is-mac
  ;; Usar Option como Meta en macOS
  (setq mac-option-modifier 'meta)
  (setq mac-command-modifier 'super)
  
  ;; Path desde shell en macOS
  (use-package exec-path-from-shell
    :config
    (when (memq window-system '(mac ns))
      (exec-path-from-shell-initialize))))

(when is-linux
  ;; Configuraciones específicas para Linux si las necesitas
  )

;; ============================================
;; ATAJOS PERSONALIZADOS
;; ============================================

;; Ventanas
(global-set-key (kbd "M-o") 'other-window)

;; Comentar/descomentar
(global-set-key (kbd "M-;") 'comment-line)

;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
