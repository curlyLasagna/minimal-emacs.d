;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(auctex buffer-terminator cape consult corfu denote denote-journal diff-hl
            dumb-jump envrc exec-path-from-shell ghostel git-auto-commit-mode
            inf-elixir magit markdown-mode nix-mode poly-markdown treesit-auto))
 '(safe-local-variable-values
   '((gac-automatically-push-p . t)
     (lsp-nix-nixd-home-manager-options-expr
      . "(builtins.getFlake (builtins.to String ./.)).homeConfigurations.\"personal-macbook\".options")
     (projectile-project-compilation-cmd . "home-manager switch --flake .#"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
