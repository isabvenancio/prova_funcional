#lang racket
(require rackunit)

;8. soma-quad-pares: usando filter, map e foldr (sem recursão explícita), devolve a soma dos quadrados dos números pares da lista.

(define (soma-quad-pares lst)
    (foldr + 0 (map (lambda (x) (* x x)) (filter even? lst))))

(check-equal? (soma-quad-pares empty) 0)
(check-equal? (soma-quad-pares '(1 2 3 4)) 20)