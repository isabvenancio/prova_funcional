#lang racket
(require rackunit)

;Todos? · algum? (parecido com o 3, conta): usando foldr.
(define (todos? p? l) (foldr (λ (x acc) (and (p? x) acc)) #t l))
(define (algum? p? l) (foldr (λ (x acc) (or (p? x) acc)) #f l))

(check-equal? (todos? even? '(2 4)) #t)
(check-equal? (algum? odd? '(2 4)) #f)