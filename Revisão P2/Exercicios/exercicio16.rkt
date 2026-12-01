#lang racket
(require rackunit)

; (f1(f2(f3(x)))).
;7. compoe-todas: recebe uma lista de funções e devolve uma única função que aplica todas, da última para a primeira.
(define (compoe-todas fs)
    (foldr (lambda (f acumulador) (lambda (x) (f (acumulador x))))
    ;foldr vai percorrer a lista da dir pra esq
    (lambda (x) x) fs)) ;;funcao identidade, valor inicial do acumulador

(check-equal? ((compoe-todas empty) 5) 5)
(check-equal? ((compoe-todas (list add1 sqr)) 3) 10)   ; (add1 (sqr 3))

;nao entendi
