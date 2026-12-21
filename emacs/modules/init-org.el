;;; init-org.el --- Org mode related configuration -*- lexical-binding: t -*-

;;; Code:

(use-package org
  :straight (:type built-in))

(use-package org-roam
  :custom
  (org-roam-directory (file-truename "~/notes"))
  :bind (("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n l" . org-roam-buffer-toggle)
         ("C-c n c" . org-roam-capture))
  :config
  (org-roam-db-autosync-mode))

(use-package org-roam-ui
  :straight
  (:host github :repo "org-roam/org-roam-ui" :branch "main"
   :files ("*.el" "out"))
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start t))

(use-package org-bullets
  :hook (org-mode . org-bullets-mode))

(provide 'init-org)
;;; init-org.el ends here
