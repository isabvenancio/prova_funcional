#lang racket
(require rackunit)

;achatada = aplainada
(define (achata lst)
    (cond 
        [(empty? lst) lst]; é vazia
        [(list? (first lst)) (append (achata (first lst))(achata (rest lst)))] ; o primeiro é uma lista
        [else (cons (first lst)(achata (rest lst)))])) ; o primeiro é um numero


(check-equal? (achata empty) empty)
(check-equal? (achata (list 1 2 3)) (list 1 2 3))
(check-equal? (achata (list 1 (list 2 (list 3 empty)) 4)) (list 1 2 3 4))
(check-equal? (achata (list (list 2 3) 8 (list 9 (list 10 11) 50) (list 10) 70)) (list 2 3 8 9 10 11 50 10 70))
