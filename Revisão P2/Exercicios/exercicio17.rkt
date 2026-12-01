#lang racket
(require rackunit)

;8. particiona: usando foldr, separa uma lista em duas: os elementos que satisfazem o predicado e os que não satisfazem.
(define (particiona p? l)
  (foldr (λ (x acc)
            (if (p? x)
                (list (cons x (first acc)) (second acc))
                (list (first acc) (cons x (second acc)))))
            (list empty empty)
            l))

(check-equal? (particiona even? empty) '(() ()))
(check-equal? (particiona even? '(1 2 3 4)) '((2 4) (1 3)))
