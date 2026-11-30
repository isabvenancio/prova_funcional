#lang racket
(require rackunit)

;4. soma-aninhada: soma todos os números de uma lista aninhada.
(define (soma-aninhada lst)
    (cond
        [(empty? lst) 0]
        [(list? (first lst)) (+ (soma-aninhada (first lst)) (soma-aninhada (rest lst)))]
        [else (+ (first lst)(soma-aninhada (rest lst)))]))

(check-equal? (soma-aninhada empty) 0)
(check-equal? (soma-aninhada (list 1 (list 2 (list 3)) empty 4)) 10)