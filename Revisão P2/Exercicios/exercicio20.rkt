#lang racket
(require rackunit)

(struct no (valor esq dir) #:transparent)

;;        5
;;      /   \
;;     3     8
;;    /     / \
;;   1     7   9
(define t (no 5 (no 3 (no 1 empty empty) empty)
                (no 8 (no 7 empty empty) (no 9 empty empty))))

;Remove o menor da ABB (parecido com L9, menor): o menor é o mais à esquerda. No lugar dele fica o filho direito.
(define (remove-menor t)
    (cond
        [(empty? t) empty]
        [(empty? (no-esq t)) (no-dir t)]
        [else (no (no-valor t) (remove-menor (no-esq t)) (no-dir t))]))

(check-equal? (remove-menor (no 5 (no 3 empty empty) empty)) (no 5 empty empty))