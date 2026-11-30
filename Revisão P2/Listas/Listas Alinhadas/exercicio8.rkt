#lang racket
(require rackunit)

(define (elemento-matriz m i j)
    (list-ref (list-ref m i) j))

; (list-ref m i): acessa a linha no índice i (que retorna uma sublista).
; (list-ref ... j): acessa a coluna no índice j dentro dessa linha retornada.

(check-equal? (elemento-matriz (list (list 1 2 3) (list 4 5 6)) 0 0) 1)
(check-equal? (elemento-matriz (list (list 1 2 3) (list 4 5 6)) 1 2) 6)
(check-equal? (elemento-matriz (list (list 1 2 3) (list 4 5 6)) 0 1) 2)

;list-ref retorna o elemento de uma lista na posição (índice) informada, começando em 0