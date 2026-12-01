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

;Lista das folhas (parecido com L4–L6, percursos):
(define (folhas t)
    (cond 
        [(empty? t) empty]
        [(and (empty? (no-esq t)) (empty? (no-dir t))) (list (no-valor t))]
        [else (append (folhas (no-esq t)) (folhas (no-dir t)))]))

(check-equal? (folhas t) '(1 7 9))