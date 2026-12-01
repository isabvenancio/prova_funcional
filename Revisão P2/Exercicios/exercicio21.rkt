#lang racket
(require rackunit)

(define (achata lst)
    (cond 
        [(empty? lst) lst]; é vazia
        [(list? (first lst)) (append (achata (first lst))(achata (rest lst)))] ; o primeiro é uma lista
        [else (cons (first lst)(achata (rest lst)))])) ; o primeiro é um numero

;Menor elemento (parecido com L3, maior):
(define (menor l)
    (define p (achata l))
    (foldr min (first p) (rest p)))

(check-equal? (menor '(4 (2 (9)) 7)) 2)