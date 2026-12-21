(require 'package)
(require 'org)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)
(package-refresh-contents)
(package-install 'f)
(package-install 's)

(message "Emacs directory: %s" user-emacs-directory)

(require 'f)
(require 's)
(require 'ob-tangle)

(setq org-confirm-babel-evaluate nil
      org-html-validation-link nil
      make-backup-files nil)

(defvar project-root
  (file-name-as-directory (expand-file-name "modules" default-directory)))

(dolist (file (f-files project-root (lambda (file) (f-ext-p file "org")) t))
  (message "Tangling %s" (f-relative file))
  (org-babel-tangle-file file))

(message "Project tangled!")
