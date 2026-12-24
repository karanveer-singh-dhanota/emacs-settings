
(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")))
(package-initialize)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(base16-everforest-dark-hard))
 '(custom-safe-themes
   '("27dac7a05a4dabd15ee4fec7c881b172cb8464a11afcf3de6ffad3c61f20247a"
     "a40703f9d1adb7ee1500d3c33ac4d62144675505ae7fe98b18a5d9ff325ee369"
     "5561f5ce05ff2572c5dada5b1054aa80a34452d0efc93864c0bf5f35a64f4e54"
     "7a306767e3d3e8caea20860f60d0a82b3efe1dee0791dc08815d1c08ae4076be"
     "a38d7a034d1c4aafd9831437fa983ce3c95de8ed20f2523f5a5a27259680ff28"
     "79b922b0d10d379c8d0e8db0f05f0eec98ed4a50cb7e199c97b0369d19e89d49"
     "b38187d29a6fcff74ac016dc941c57184dba1a32da461eb2d87901928383532d"
     "882d6a5981fd85d9f987d31623e25e69b8d5635a53ab442f1a51e7c252790320"
     "c105fd4a19da560002ec798cb88c3589b7b0449613e53cbd28ead89a46774483"
     "1f82b7df8a4ce0e2ba3b0217d2c552b2fe5b5dd1244481cb65bef733f9818c63"
     "c99bd5c62008a38af64a198d1b511509895c83ac45bb90ea8fed82f0e906ecd1"
     "0672d7fbe7fa24344bbe98461a8db26cb52a074354f9a4529cea4ba1af456044"
     "dab1f7d14b327870ebaf358c0c35c6d5ff393e5c79b3e66a528a2e779f39834a"
     "c7951fc937039f8f1640fce55d97628d8b2cd124461d6a28dce13fcc29fbed1d"
     "e1a3810bf01e659da4ee5b46bcd2450a42bc7bcf1d701add0a6e96665c3a2e2f"
     "3f48acc0b6cbedc3126e25eaad128f580d445654eab6602373061cb793ce58c7"
     "847025d7513316abf78a6a26eb785d7979d0fa891cee2dc76d519220c30d043d"
     "a50d025e0eb240f59748be7fcd3251a4b0372071546443e57f701f8a8531b764"
     "bff7b12e47678c11d4ca664ef81e49c6bfaea997493de89bcd5b39ae24311242"
     "9777774c632c27aafcd20e969626f87177e3d3ff526badd4bec90b33ed3ab73b"
     "31cd256bcbfca6f2ef12acd3083d5e11c78f3d118f6eb5fa00f0e18a8078fa38"
     "03183bd97449f3695456fc5c8b5dea62fad3cfcdeb8534340b72105821de1dc1"
     "623e9fe0532cc3a0bb31929b991a16f72fad7ad9148ba2dc81e395cd70afc744"
     "7d3d94ede53f6cabc164a8040cbc9d8ac0b62cf6bacb1ae972469c382dcb3888"
     "ac068453acfa7c3cedd4ad1db7a49230657e5e9c8e2fe4ec287cffc2b8310384"
     "428482a4362bf1001cc36d52fb4b3c2241054c2ac7e0065608acbee27148a76b"
     "d49b785b8be354474424778a3c299adc0f850e2625677a6ab16550131443ee93"
     "5ce25e045ab0c4a295058d6f2bec71c0fb15e1ec3accea21a4d9926684544ac6"
     "b06515d6a7a314e927fd065458b972acde6e3e2c4e1492ad02d5768d5b3e2c10"
     "af871d787bcfd460defa953d05bc7a5dd6eda5b6bad2c72236059455d60aa8e7"
     "e338de851db9cb260207b8b7246761585e79a489c7750110e01c10e216af495f"
     "653bc7ac0de0537b10facb11a2872b7dbe1da12eec99d19adead120aa6285712"
     "728eaa5a5cd3dc3e3b8571e6ceb55df7c388efb2ef57d90f5beb31b3f48126d0"
     "6ac2faf17d4d37b6f4bc08203b70e82f4b3b5ce76f102fb4802b3f6c74460743"
     default))
 '(inhibit-startup-screen t)
 '(package-selected-packages
   '(auto-complete awk-ts-mode base16-theme company green-screen-theme
		   jedi-core lsp-intellij lsp-java lsp-metals
		   lsp-pyright lsp-python-ms lsp-ui orderless
		   projectile scala-mode vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:height 200 :family "Menlo")))))

(menu-bar-mode -1)
(tool-bar-mode -1)
(global-display-line-numbers-mode t)


(use-package company
  :ensure t
  :init
  (global-company-mode))

  
 ;; Python
(use-package lsp-pyright
  :ensure t)

;; Java
(use-package lsp-java
  :ensure t)

;; Scala
(use-package scala-mode
  :ensure t)

(use-package lsp-metals
  :ensure t)

(use-package lsp-mode
  :ensure t
  :hook ((python-mode . lsp)
	 (java-mode . lsp)
         (c-mode . lsp)
         (c++-mode . lsp)
	 (scala-mode . lsp)
	 (js-mode . lsp)
	 )

  :init
  (setq lsp-completion-provider :capf))

(require 'projectile)
(projectile-mode +1)

;; Remember what was open
(setq desktop-path (list user-emacs-directory)
      desktop-save t
      desktop-load-locked-desktop t)
(desktop-save-mode 1)
(save-place-mode 1)

;; File sidebar: C-c t
(use-package treemacs
  :bind ("C-c t" . treemacs)
  :config
  (treemacs-follow-mode 1)
  (treemacs-filewatch-mode 1))

;; Optional extras
(use-package which-key          ; shows available keys
  :config (which-key-mode 1))
(use-package vertico            ; better menus
  :config (vertico-mode 1))
(use-package orderless          ; easier searching in menus
  :custom (completion-styles '(orderless basic)))
(use-package magit              ; Git: C-x g
  :bind ("C-x g" . magit-status))
