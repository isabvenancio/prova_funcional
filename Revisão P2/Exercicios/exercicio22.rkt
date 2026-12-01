#lang racket
(require rackunit)

;Coluna j · soma das colunas · maior de cada linha (parecidos com L5 e L8)

(define (coluna m j) 
    (map (λ (linha) (list-ref linha j)) m))

(define (soma-colunas m) 
    (apply map + m))

(check-equal? (coluna '((1 2 3) (4 5 6)) 1) '(2 5))
(check-equal? (soma-colunas '((1 2 3) (4 5 6))) '(5 7 9))
(check-equal? (map (λ (lin) (foldr max (first lin) (rest lin))) '((1 3 2) (6 4 5))) '(3 6))