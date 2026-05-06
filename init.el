;;
;;
;;  Configura os repositórios
;;
;;

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "http://melpa.org/packages/") t)

;;;; 
;;;;
;;;;
;;;;
;;;;
;;;; 
;;        Um pacote para leitura de ePub em um buffer.
;;
;;
;;

(use-package nov
  :ensure t
  )

(add-to-list 'auto-mode-alist '("\\.epub\\'" . nov-mode))

(setq nov-unzip-program (executable-find "bsdtar")
      nov-unzip-args '("-xC" directory "-f" filename))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-agenda-files
   '("~/J.D/0. Organização & Sistemas/02. Eu/Org/calendario.org"
     "/home/coscal/J.D/0. Organização & Sistemas/02. Eu/Org/habitos.org"
     "/home/coscal/J.D/0. Organização & Sistemas/02. Eu/Org/saude.org"
     "/home/coscal/J.D/1. Estudo/11. Faculdade & Academia/11.00 Graduação/1s2026/1s2026.org"
     "/home/coscal/J.D/1. Estudo/11. Faculdade & Academia/11.02 AEX/aex-nomear.org"
     "/home/coscal/J.D/1. Estudo/11. Faculdade & Academia/11.01 Pós/SIN5007 - Reconhecimento de Padrões/trabalho-de-curso.org"
     "/home/coscal/J.D/1. Estudo/11. Faculdade & Academia/11.01 Pós/SIN5032 - Experimentação em Aprendizado de Máquina Supervisionado/ep1.org"
     "/home/coscal/J.D/1. Estudo/13. Grupos de Interesse/13.00 - Conway/conway.org"))
 '(package-selected-packages '(company magit nix-mode nov org-roam pdf-tools projectile)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


;; Para que as linhas deem wrap around

(global-visual-line-mode t)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                        ;;
;;  Configurações do Org  ;;
;;                        ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Recomendadoe pelos próprios documentos
; ainda mais, para que esteja sempre acessível em qualquer /buffer/

(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)


;; Templates de captura

(setq org-capture-templates
      '(
	("i" "Ideias")
	
	("il" "Livro para ler" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Livros")
	 "* %? :livro:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:END:\n")

	("iv" "Vídeo para fichar" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Vídeos")
	 "* %? :video:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:Link: %^{Link: }L\n:END:\n")

	("is" "Site, artigo ou blog para ler" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Sites")
	 "* %? :site:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:Link: %^{Link: }L\n:END:\n")

	("if" "Filme para assistir" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Filmes")
	 "* %? :filme:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:END:\n")

	("ij" "Jogo para jogar" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Jogos")
	 "* %? :jogo:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:END:\n")

	("iv" "Evento ou local para visitar" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Lugares")
	 "* %? :local:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:Endereco: %^{Endereço: }\n:END:\n")

	("ip" "Projeto para começar" entry
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/ideias.org" "Projetos")
	 "* %? :projeto:\n:PROPERTIES:\n:Data_add: %^{Data de adição}u\n:END:\n")

	("s" "Saúde")

	("sp" "Peso" table-line
	 (file+headline "~/J.D/0. Organização & Sistemas/02. Eu/Org/saude.org" "Peso")
	 " |%u|%^{Peso}|%^{\% de Gordura}|"
	 )
	)
      )



;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;;  Configuração do Roam
;;  
;;  Copiado, principalmente, daqui: https://systemcrafters.net/build-a-second-brain-in-emacs/getting-started-with-org-roam/
;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package org-roam
  :ensure t
  )

(setq org-roam-directory "~/J.D/0. Organização & Sistemas/03. Roam/")
(setq org-roam-dailies-directory "~/J.D/0. Organização & Sistemas/02. Eu/Roam Dailies/")
(global-set-key (kbd "C-c n l") #'org-roam-buffer-toggle)
(global-set-key (kbd "C-c n f") #'org-roam-node-find)
(global-set-key (kbd "C-c n i") #'org-roam-node-insert)
(global-set-key (kbd "C-c n d") #'org-roam-dailies-map)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                              ;;
;;  Configurações do org-babel  ;;
;;                              ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;; Principalmente, precisamos ligar o suporte para as línguas:

(org-babel-do-load-languages
 'org-babel-load-languages
 '(
   (C . t) ;; Para C, C++ e D, curiosamente. Veja: https://orgmode.org/worg/org-contrib/babel/languages/ob-doc-C.html
   (emacs-lisp . t)
   (shell . t)
   (python . t)
   (java . t)
   )
 )


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                              ;;
;;  Configurações do pdf-tools  ;;
;;                              ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package pdf-tools
  :ensure t
  )

;;
;;
;;
;;  Escolha de temas, pra deixar tudo legal
;;
;;
;;

(load-theme 'modus-vivendi-tinted)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                              ;;
;;  Configurações do Magit      ;;
;;                              ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(use-package magit
  :ensure t
  )

(global-set-key (kbd "C-x g") #'magit-status)
(global-set-key (kbd "C-c g") #'magit-dispatch)
(global-set-key (kbd "C-c f") #'magit-file-dispatch)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                              ;;
;;  Configurações do Projectile ;;
;;                              ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package projectile
  :ensure t
  )

;; Configurações sugeridas pelo projeto. Foi só um copia e cola

(projectile-mode +1)
(define-key projectile-mode-map (kbd "s-p") 'projectile-command-map)
(define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                                    ;;
;;  Configurações do Eglot + Company  ;;
;;                                    ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; +---------+
;; |  Eglot  |
;; +---------+
;; Ele já vem incluso, então não temos muito o que fazer, além de dizer
;; que precisamos fazer a instalação do(s) servidor(es) de linguagem(ns)
;;
;; No caso do Arch Linux, clang já inclui o clangd



;; +-----------+
;; |  Company  |
;; +-----------+
;; Esse cara daqui é que nos dá o /autocomplete/ comum em IDEs
;; Nesse caso, configuramos para que ele fique bonitinho lá embaixo, sem
;; encher o nosso saco.

(use-package company
  :ensure t
  )


;; No caso, essa é a padrão, mas vou deixar assim por enquanto

(setq company-frontends '(company-pseudo-tooltip-unless-just-one-frontend
 company-preview-if-just-one-frontend company-echo-metadata-frontend))

;; +----------+
;; | Nix Mode |
;; +----------+
;; Habilita o nix-mode para podermos editar arquivos do nixOS (e do gerenciador
;; de pacotes) melhor, com _syntax highlight_ e todo o resto
;;

(use-package nix-mode
  :ensure t
  :mode "\\.nix\\'")
