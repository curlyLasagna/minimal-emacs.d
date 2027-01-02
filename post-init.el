;;; post-init.el --- DESCRIPTION -*- no-byte-compile: t; lexical-binding: t; -*-
(electric-pair-mode 1)
(delete-selection-mode 1)
(fido-mode 1)
(which-key-mode 1)
(repeat-mode 1)
(add-hook 'prog-mode-hook #'flymake-mode)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(setq-default display-line-numbers-type 'relative)
(setq use-package-enable-imenu-support t)
(setq dired-kill-when-opening-new-dired-buffer t)

(setq user-emacs-directory (expand-file-name "var/" minimal-emacs-user-directory))
(setq package-user-dir (expand-file-name "elpa" user-emacs-directory))

(use-package poly-markdown)
(use-package corfu
  ;; Optional customizations
  :custom
  (corfu-cycle t)                ;; Enable cycling for `corfu-next/previous'
  (corfu-count 5)
  ;; (corfu-quit-at-boundary nil)   ;; Never quit at completion boundary
  ;; (corfu-quit-no-match nil)      ;; Never quit, even if there is no match
  ;; (corfu-preview-current nil)    ;; Disable current candidate preview
  ;; (corfu-preselect 'prompt)      ;; Preselect the prompt
  ;; (corfu-on-exact-match 'insert) ;; Configure handling of exact matches

  ;; Enable Corfu only for certain modes. See also `global-corfu-modes'.
  :hook ((prog-mode . corfu-mode))

  :init
  ;; Recommended: Enable Corfu globally.  Recommended since many modes provide
  ;; Capfs and Dabbrev can be used globally (M-/).  See also the customization
  ;; variable `global-corfu-modes' to exclude certain modes.
  ;; (global-corfu-mode 1)
  ;; Disable Ispell completion function. As an alternative try `cape-dict'.
  (setq text-mode-ispell-word-completion nil)

  ;; Hide commands in M-x which do not apply to the current mode.
  (setq read-extended-command-predicate #'command-completion-default-include-p)

  ;; Enable optional extension modes:
  (corfu-history-mode)
  (corfu-mouse-mode)
  (corfu-popupinfo-mode)
  :commands
  corfu-mode
  )

;; Org mode is a major mode designed for organizing notes, planning, task
;; management, and authoring documents using plain text with a simple and
;; expressive markup syntax. It supports hierarchical outlines, TODO lists,
;; scheduling, deadlines, time tracking, and exporting to multiple formats
;; including HTML, LaTeX, PDF, and Markdown.
(use-package org
  :commands (org-mode
             org-version)
  :mode
  ("\\.org\\'" . org-mode)
  :init
  (setq org-hide-leading-stars t)
  (setq org-startup-indented t)
  (setq org-adapt-indentation nil)

  (setq org-src-content-indentation 0)
  (with-suppressed-warnings ((obsolete org-edit-src-content-indentation))
    (setq org-edit-src-content-indentation 0))

  ;; (setq org-fontify-done-headline t)
  ;; (setq org-fontify-todo-headline t)
  ;; (setq org-fontify-whole-heading-line t)
  ;; (setq org-fontify-quote-and-verse-blocks t)
  (setq org-startup-truncated t))

(use-package cape
  :commands (cape-dabbrev
             cape-file
             cape-elisp-block)
  :bind ("C-c p" . cape-prefix-map)
  :init
  ;; Add to the global default value of `completion-at-point-functions' which is
  ;; used by `completion-at-point'.
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block))

;; The markdown-mode package provides a major mode for Emacs for syntax
;; highlighting, editing commands, and preview support for Markdown documents.
;; It supports core Markdown syntax as well as extensions like GitHub Flavored
;; Markdown (GFM).
(use-package markdown-mode
  :commands (gfm-mode
             gfm-view-mode
             markdown-mode
             markdown-view-mode)
  :mode (("\\.markdown\\'" . markdown-mode)
         ("\\.md\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode))
  :bind
  (:map markdown-mode-map
        ("C-c C-e" . markdown-do)))

;; A few more useful configurations...
(use-package emacs
  :custom
  ;; TAB cycle if there are only few candidates
  ;; (completion-cycle-threshold 3)

  ;; Enable indentation+completion using the TAB key.
  ;; `completion-at-point' is often bound to M-TAB.
  (tab-always-indent 'complete)

  ;; Emacs 30 and newer: Disable Ispell completion function.
  ;; Try `cape-dict' as an alternative.
  (text-mode-ispell-word-completion nil)

  ;; Hide commands in M-x which do not apply to the current mode.  Corfu
  ;; commands are hidden, since they are not used via M-x. This setting is
  ;; useful beyond Corfu.
  (read-extended-command-predicate #'command-completion-default-include-p))

;; Use Dabbrev with Corfu!
(use-package dabbrev
  ;; Swap M-/ and C-M-/
  :bind (("M-/" . dabbrev-completion)
         ("C-M-/" . dabbrev-expand))
  :config
  ;; Ignore text from these modes
  (add-to-list 'dabbrev-ignored-buffer-regexps "\\` ")
  (add-to-list 'dabbrev-ignored-buffer-modes 'authinfo-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'doc-view-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'pdf-view-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'tags-table-mode))

;; Set up the Language Server Protocol (LSP) servers using Eglot.
(use-package eglot
  :ensure nil
  :commands (eglot-ensure
             eglot-format-buffer))

(use-package buffer-terminator
  :commands buffer-terminator-mode
  :init
  ;; Enable/Disable verbose mode to log buffer cleanup events
  (setq buffer-terminator-verbose nil)

  ;; Set the inactivity timeout (in seconds) after which buffers are considered
  ;; inactive (default is 30 minutes):
  (setq buffer-terminator-inactivity-timeout (* 30 60)) ; 30 minutes

  ;; Define how frequently the cleanup process should run (default is every 10
  ;; minutes):
  (setq buffer-terminator-interval (* 10 60)) ; 10 minutes

  (buffer-terminator-mode 1))

(use-package consult
  :bind (("C-x b" . consult-buffer)
         ("C-c f" . consult-recent-file)
         ("C-c s" . consult-ripgrep)
         ))

(use-package ghostel
  :hook (after-init . ghostel-status-indicator-mode)
  :preface
  (defun my/consult-ghostel-project-list-buffers ()
    "Pick a ghostel buffer in the current project with Consult preview."
    (interactive)
    (require 'consult)
    (require 'ghostel-project)
    (let ((bufs (ghostel-project-buffer-list)))
      (unless bufs
        (user-error "No ghostel buffers in this project"))
      (consult--read (mapcar #'buffer-name bufs)
                     :prompt "Project ghostel buffer: "
                     :category 'buffer
                     :require-match t
                     :sort nil
                     :annotate (lambda (cand)
                                 (consult--annotate-align
                                  cand (ghostel-annotate-buffer cand)))
                     :state (consult--buffer-state))))
  :bind (("C-x C-g n" . ghostel-project-new)
         ("C-x C-g b" . my/consult-ghostel-project-list-buffers)
         :map ghostel-semi-char-mode-map
         ("C-s"  . consult-line)
         ("C-k"  . my/ghostel-send-C-k-and-kill)
         )
  :config
  (defun my/ghostel-send-C-k-and-kill ()
    "Send `C-k' to ghostel.
Like normal Emacs `C-k'.  Kill to end of line and put content in kill-ring."
    (interactive)
    (kill-ring-save (point) (line-end-position))
    (ghostel-send-key "k" "ctrl")))

(use-package envrc
  :hook (after-init . envrc-global-mode))

(use-package treesit-auto
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

(use-package org
  :ensure nil
  :hook (org-mode . org-indent-mode))

(setq completion-auto-help nil)
;; Auto-revert is a feature that automatically updates the contents of a buffer
;; to reflect changes made to the underlying file on disk.
;; (setq auto-revert-verbose t)
(setq auto-revert-interval 3)
(setq auto-revert-remote-files nil)
(setq auto-revert-use-notify t)
(setq auto-revert-avoid-polling nil)
(global-auto-revert-mode 1)

;; Recentf maintains a list of recently accessed files, making it easier to
;; reopen files you have worked on recently.
(setq recentf-auto-cleanup (if (daemonp) 300 'never))
(setq recentf-exclude
      (list "\\.tar$" "\\.tbz2$" "\\.tbz$" "\\.tgz$" "\\.bz2$"
            "\\.bz$" "\\.gz$" "\\.gzip$" "\\.xz$" "\\.zip$"
            "\\.7z$" "\\.rar$"
            "COMMIT_EDITMSG\\'"
            "\\.\\(?:gz\\|gif\\|svg\\|png\\|jpe?g\\|bmp\\|xpm\\)$"
            "-autoloads\\.el$" "autoload\\.el$"))
(recentf-mode 1)

;; A cleanup depth of -90 ensures that `recentf-cleanup' runs before
;; `recentf-save-list', allowing stale entries to be removed before the list
;; is saved by `recentf-save-list', which is automatically added to
;; `kill-emacs-hook' by `recentf-mode'.
(add-hook 'kill-emacs-hook
          (lambda ()
            (if (fboundp 'recentf-cleanup)
                (recentf-cleanup)
              (error "Function recentf-cleanup is not found")))
          -90)

(when (display-graphic-p)
  (set-frame-font "IoskeleyMono Nerd Font Mono 13" nil t))

(use-package denote
  :hook (dired-mode . denote-dired-mode)
  :bind
  (("C-c n n" . denote)
   ("C-c n r" . denote-rename-file)
   ("C-c n l" . denote-link)
   ("C-c n b" . denote-backlinks)
   ("C-c n d" . denote-dired)
   ("C-c n s" . denote-grep))
  :config
  (setq denote-directory (expand-file-name "~/Documents/OrgNotes/denotes/"))
  ;; Automatically rename Denote buffers when opening them so that
  ;; instead of their long file name they have, for example, a literal
  ;; "[D]" followed by the file's title.  Read the docstring of
  ;; `denote-rename-buffer-format' for how to modify this.
  (denote-rename-buffer-mode 1))

(use-package denote-journal
  :commands ( denote-journal-new-entry
              denote-journal-new-or-existing-entry
              denote-journal-path-to-new-or-existing-entry
              denote-journal-link-or-create-entry )
  :bind (("C-c n j" . denote-journal-new-or-existing-entry)
         :map denote-journal-calendar-mode-map
         ("N" . denote-journal-calendar-new-or-existing)
         ("F" . denote-journal-calendar-find-file))
  :hook (calendar-mode . denote-journal-calendar-mode)
  :config
  ;; Default journal directory for `denote-journal-new-or-existing-entry'
  ;; and `denote-journal-calendar-mode'.
  (setq denote-journal-directory
        (expand-file-name "personal/journal" denote-directory))
  ;; Default keyword for new journal entries. It can also be a list of
  ;; strings.
  (setq denote-journal-keyword "journal")
  ;; Read the doc string of `denote-journal-title-format'.
  (setq denote-journal-title-format 'day-date-month-year)
  ;; One journal file per day.
  (setq denote-journal-interval 'daily))

(defvar denote-use-directory)
(defvar denote-journal-directory)
(defvar denote-journal-interval)

(defun my/denote-org-capture-in-subdir (subdir)
  "Create a Denote note via `org-capture' in SUBDIR of `denote-directory'."
  (require 'denote)
  (let* ((dir (expand-file-name subdir (car (denote-directories))))
         (denote-use-directory dir))
    (unless (file-directory-p dir)
      (make-directory dir :parents))
    (denote-org-capture)))

(defun my/denote-capture-personal-note ()
  "Create a personal Denote note via `org-capture'."
  (my/denote-org-capture-in-subdir "personal"))

(defun my/denote-capture-work-note ()
  "Create a work Denote note via `org-capture'."
  (my/denote-org-capture-in-subdir "work"))

(defun my/denote-journal-path-in-subdir (subdir)
  "Return path to today's journal entry in SUBDIR of `denote-directory'."
  (require 'denote-journal)
  (let ((denote-journal-directory
         (expand-file-name subdir (car (denote-directories)))))
    (denote-journal-path-to-new-or-existing-entry nil denote-journal-interval)))

(defun my/denote-personal-journal-path ()
  "Return path to today's personal Denote journal entry."
  (my/denote-journal-path-in-subdir "personal/journal"))

(defun my/denote-work-journal-path ()
  "Return path to today's work Denote journal entry."
  (my/denote-journal-path-in-subdir "work/journal"))

(defvar my/finances-file (expand-file-name "~/Documents/OrgNotes/finances.org")
  "Path to the monthly finances Org file.")

(defvar my/finances--capture-period nil
  "Cons cell (YEAR . MONTH-NUM) chosen during the active finance capture.")

(defun my/finances-capture-template ()
  "Prompt for month and year, then return a monthly finances Org template."
  (require 'calendar)
  (require 'cl-lib)
  (let* ((months (append calendar-month-name-array nil))
         (default-month (format-time-string "%B"))
         (default-year (string-to-number (format-time-string "%Y")))
         (month-name (completing-read
                      (format "Month (default %s): " default-month)
                      months nil t nil nil default-month))
         (month-num (1+ (cl-position month-name months :test #'string=)))
         (year (read-number "Year: " default-year))
         (last-day (calendar-last-day-of-month month-num year))
         (start-ts (format-time-string
                    "[%Y-%m-%d %a]" (encode-time 0 0 0 1 month-num year)))
         (end-ts (format-time-string
                  "[%Y-%m-%d %a]" (encode-time 0 0 0 last-day month-num year)))
         (income-name (format "Income_%04d_%02d" year month-num))
         (expenses-name (format "Expenses_%04d_%02d" year month-num)))
    (setq my/finances--capture-period (cons year month-num))
    (format
     (concat
      "* %s %s -- %s\n"
      "** Income\n"
      "#+NAME: %s\n"
      "| Source       | Date Received |  Pay | Notes |\n"
      "|--------------+---------------+------+-------|\n"
      "| Source 1     |               | 0.00 |       |\n"
      "|--------------+---------------+------+-------|\n"
      "| Total Income |               | 0.00 |       |\n"
      "#+TBLFM: @>$3=vsum(@I..@II);%%.2f\n\n"
      "** Expenses\n"
      "#+NAME: %s\n"
      "| Category      | Description | Amount |\n"
      "|---------------+-------------+--------|\n"
      "| Category 1    | Item        |   0.00 |\n"
      "|---------------+-------------+--------|\n"
      "| Total Expense |             |   0.00 |\n"
      "#+TBLFM: @>$3=vsum(@I..@II);%%.2f\n\n"
      "** Summary\n"
      "| Metric         | Amount |\n"
      "|----------------+--------|\n"
      "| Total Income   |   0.00 |\n"
      "| Total Expenses |   0.00 |\n"
      "|----------------+--------|\n"
      "| Net Cash Flow  |   0.00 |\n"
      "#+TBLFM: @2$2=remote(%s,@>$3);%%.2f::@3$2=remote(%s,@>$3);%%.2f::@>$2=@-2$2-@-1$2;%%.2f\n")
     month-name start-ts end-ts
     income-name expenses-name income-name expenses-name)))

(defun my/finances-capture-target ()
  "Move point to the `* YEAR Pay Periods' heading, creating it if missing."
  (require 'calendar)
  (let* ((year (or (car my/finances--capture-period)
                   (string-to-number (format-time-string "%Y"))))
         (month-num (or (cdr my/finances--capture-period)
                        (string-to-number (format-time-string "%m"))))
         (month-name (aref calendar-month-name-array (1- month-num)))
         (year-heading (format "%04d Pay Periods" year)))
    (goto-char (point-min))
    (if (re-search-forward
         (concat "^\\* " (regexp-quote year-heading) "[ \t]*$") nil t)
        (progn
          (beginning-of-line)
          (let ((subtree-end (save-excursion
                               (org-end-of-subtree t t)
                               (point))))
            (when (save-excursion
                    (re-search-forward
                     (concat "^\\*\\* " (regexp-quote month-name) "\\b")
                     subtree-end t))
              (user-error "Pay period for %s %04d already exists" month-name year))))
      (goto-char (point-max))
      (unless (bolp) (insert "\n"))
      (insert "\n* " year-heading "\n")
      (forward-line -1))))

(use-package org-capture
  :ensure nil
  :bind ("C-c c" . org-capture)
  :config
  (dolist (template
           '(("p" "Personal")
             ("pn" "Personal note" plain
              (file denote-last-path)
              #'my/denote-capture-personal-note
              :no-save t
              :immediate-finish nil
              :kill-buffer t
              :jump-to-captured t)
             ("pj" "Personal journal" entry
              (file my/denote-personal-journal-path)
              "* %U %?\n%i"
              :kill-buffer t
              :empty-lines 1)
             ("w" "Work")
             ("wn" "Work note" plain
              (file denote-last-path)
              #'my/denote-capture-work-note
              :no-save t
              :immediate-finish nil
              :kill-buffer t
              :jump-to-captured t)
             ("wj" "Work journal" entry
              (file my/denote-work-journal-path)
              "* %U %?\n%i"
              :kill-buffer t
              :empty-lines 1)
             ("f" "Finance pay period" entry
              (file+function my/finances-file my/finances-capture-target)
              #'my/finances-capture-template
              :empty-lines-before 1
              :immediate-finish t
              :jump-to-captured t)))
    (add-to-list 'org-capture-templates template t)))

(defun my/toggle-maximize-window ()
  "Maximize current window or restore previous window layout."
  (interactive)
  (if (and (= 1 (length (window-list)))
           (get-register ?_))
      (jump-to-register ?_)
    (window-configuration-to-register ?_)
    (delete-other-windows)))

(global-set-key (kbd "C-x C-z") #'my/toggle-maximize-window)

(use-package dumb-jump
  :commands dumb-jump-xref-activate
  :init
  ;; Register `dumb-jump' as an xref backend so it integrates with
  ;; `xref-find-definitions'. A priority of 80 ensures it is used only when no
  ;; more specific backend is available.
  (with-eval-after-load 'xref
    (add-hook 'xref-backend-functions #'dumb-jump-xref-activate 80))

  (setq dumb-jump-aggressive nil)
  ;; (setq dumb-jump-quiet t)

  ;; Number of seconds a rg/grep/find command can take before being warned to
  ;; use ag and config.
  (setq dumb-jump-max-find-time 3)

  ;; Use `completing-read' so that selection of jump targets integrates with the
  ;; active completion framework (e.g., Vertico, Ivy, Helm, Icomplete),
  ;; providing a consistent minibuffer-based interface whenever multiple
  ;; definitions are found.
  (setq dumb-jump-selector 'completing-read)

  :config
  ;; If ripgrep is available, force `dumb-jump' to use it because it is
  ;; significantly faster and more accurate than the default searchers (grep,
  ;; ag, etc.).
  (when (executable-find "rg")
    (setq dumb-jump-force-searcher 'rg)
    (setq dumb-jump-prefer-searcher 'rg)))

(use-package diff-hl
  :commands (diff-hl-mode
             global-diff-hl-mode)
  :hook (prog-mode . diff-hl-mode)
  :init
  (setq diff-hl-flydiff-delay 0.4)  ; Faster
  (setq diff-hl-show-staged-changes nil)  ; Realtime feedback
  (setq diff-hl-update-async t)  ; Do not block Emacs
  (setq diff-hl-global-modes '(not pdf-view-mode image-mode)))

(use-package exec-path-from-shell
  :demand t
  :commands exec-path-from-shell-initialize
  :defines exec-path-from-shell-variables
  :config
  (dolist (var '("TMPDIR"
                 "SSH_AUTH_SOCK" "SSH_AGENT_PID"
                 "GPG_AGENT_INFO"
                 ;; "FZF_DEFAULT_COMMAND" "FZF_DEFAULT_OPTS" ; fzf
                 ;; "VIRTUAL_ENV" ; Python
                 ;; "GOPATH" "GOROOT" "GOBIN" ; Go
                 ;; "CARGO_HOME" "RUSTUP_HOME" ; Rust
                 ;; "NVM_DIR" "NODE_PATH" ; Node/JS
                 "LANG" "LC_CTYPE"))
    (add-to-list 'exec-path-from-shell-variables var))
  ;; Initialize
  (exec-path-from-shell-initialize))

(when custom-file
  (load custom-file 'noerror 'nomessage))
