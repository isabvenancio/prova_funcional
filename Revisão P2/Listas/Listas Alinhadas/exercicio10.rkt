#lang racket
(require rackunit)

;; Devolve os elementos da diagonal principal de uma matriz quadrada.
(define (diagonal-principal m)
    (cond
        [(empty? m) empty]
        [else (cons (list-ref (first m) (- (length (first m)) (length m))) (diagonal-principal (rest m)))]))

(check-equal? (diagonal-principal empty) empty)
(check-equal? (diagonal-principal (list (list 1 2 3) (list 4 5 6) (list 7 8 9))) (list 1 5 9))