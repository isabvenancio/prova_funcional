#lang racket
(require rackunit)

(define (diagonal-secundaria m)
    (cond
        [(empty? m) empty]
        [else (cons (list-ref (first m) (sub1 (length m))) (diagonal-secundaria (rest m)))]))

(check-equal? (diagonal-secundaria empty) empty)
(check-equal? (diagonal-secundaria (list (list 5))) (list 5))
(check-equal? (diagonal-secundaria (list (list 1 2) (list 3 4))) (list 2 3))
(check-equal? (diagonal-secundaria (list (list 1 2 3) (list 4 5 6) (list 7 8 9)))
              (list 3 5 7))