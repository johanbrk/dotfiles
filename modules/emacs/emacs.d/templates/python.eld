python-mode python-ts-mode

(def "def " p "(" p "):" n> q)
(for "for " (p "i") " in " p ":" n> q)
(forr "for " (p "i") " in range" "(" p "):" n> q)

;; Conditionals.
(if "if " p ":" n> q)
(ife "if " (p "True") ":" n> (p "pass") n
     "else:" > n> (p "pass") q)
