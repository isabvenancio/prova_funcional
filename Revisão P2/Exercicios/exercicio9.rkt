#lang racket
(require rackunit)

;9. repete: recebe uma função f e um natural n, e devolve uma função que aplica f n vezes.

(define (repete f n)
    (if (zero? n)
        (lambda (x) x)
        (lambda (x) (f ((repete f (sub1 n)) x)))))

(check-equal? ((repete add1 3) 0) 3)
(check-equal? ((repete (lambda (x) (* 2 x)) 4) 1) 16)