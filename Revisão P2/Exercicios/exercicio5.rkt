#lang racket
(require rackunit)

;5. substitui: troca todas as ocorrências de velho por novo, em qualquer nível.
(define (substitui lst velho novo)
    (cond
        [(empty? lst) empty]
        [(list? (first lst)) (cons (substitui (first lst) velho novo) (substitui (rest lst) velho novo))]
        [(equal? (first lst) velho) (cons novo (substitui (rest lst) velho novo))]
        ;verifica se o primeiro item da lista é igual ao valor "velho". Se for, substitui pelo valor "novo" e continua a busca no resto da lista. (cons (novo) (resto da lista))
        [else (cons (first lst)(substitui (rest lst) velho novo))]))


(check-equal? (substitui '(1 (2 1) ((1))) 1 9) '(9 (2 9) ((9))))