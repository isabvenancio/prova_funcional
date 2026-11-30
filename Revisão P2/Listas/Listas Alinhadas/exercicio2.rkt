#lang racket
(require rackunit)

(define (soma lst)
    (cond
        [(empty? lst) 0]
        [(list? (first lst)) (+ (soma (first lst)) (soma (rest lst)))]
        [else (+ (first lst) (soma (rest lst)))]))

(check-equal? (soma empty) 0)
(check-equal? (soma (list 1 2 3)) 6)
(check-equal? (soma (list (list 1 (list empty 3)) (list 4 5) 4 6 7)) 30)