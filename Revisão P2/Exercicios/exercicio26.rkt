#lang racket
(require rackunit)

;Número variável de parâmetros (parecidos com o 8 e o 10):
(define (media . ns) (/ (apply + ns) (length ns)))
(define (maiores-que x . outros) (filter (λ (y) (> y x)) outros))

(check-equal? (media 2 4 6) 4)
(check-equal? (maiores-que 3 1 5 2 8) '(5 8))