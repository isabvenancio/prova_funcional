#lang racket
(require rackunit)

(define (matriz? lst)
;; #t se todas as linhas de m são listas com exatamente n elementos.
    (define (linhas-com-tamanho? m n)
        (cond
            [(empty? m) #t]
            [else (and (list? (first m))(= (length (first m)) n)(linhas-com-tamanho? (rest m) n))]))

    (cond
        [(empty? lst) #t]
        [(list? (first lst)) (linhas-com-tamanho? lst (length (first lst)))]
        [else #f]))

(check-equal? (matriz? empty) #t)
(check-equal? (matriz? (list (list 1 2) (list 3 4) (list 5 6))) #t)
(check-equal? (matriz? (list (list 1 2) (list 3))) #f)
(check-equal? (matriz? (list 1 2 3)) #f)
(check-equal? (matriz? (list (list 1 2) 3)) #f)

;nao entendi porra nenhuma