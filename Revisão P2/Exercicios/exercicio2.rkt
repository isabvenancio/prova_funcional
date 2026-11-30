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

;2. espelho: devolve a árvore espelhada (a esquerda e a direita trocadas em todos os níveis).
(define (espelho t)
    (cond
        [(empty? t) empty]
        [else (no (no-valor t) (espelho (no-dir t)) (espelho (no-esq t)))]))

(check-equal? (espelho (no 1 (no 2 empty empty) empty))
              (no 1 empty (no 2 empty empty)))