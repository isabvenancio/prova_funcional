#lang racket
(require rackunit)

;6. profundidade: devolve o nível máximo de aninhamento. Uma lista sem sublistas tem profundidade 1.
(define (profundidade lst)
    (cond
        [(empty? lst) 1]
        ;A  profundidade  de  uma  lista  vazia  ou  de  uma lista somente com elementos atômicos é 1.
        [(list? (first lst)) (max (add1 (profundidade (first lst))) (profundidade (rest lst)))]
        ;A profundidade de uma lista aninhada é a maior profundidade de todas as listas que ela contém mais 1. 
        [else (first lst)(profundidade (rest lst))]))
        ;O Racket calcula (first lst), joga o resultado fora e devolve só o da última, (profundidade (rest lst)) -> ent n serve pra nada, mas como padrao, deixei

(check-equal? (profundidade '(1 2)) 1)
(check-equal? (profundidade '(1 (2 (3)))) 3)
(check-equal? (profundidade (list (list 2 3) 8 (list 9 (list 10 11) 50) (list 10) 70)) 3)
(check-equal? (profundidade (list 1 empty)) 2)                  ; a lista vazia conta como uma lista dentro
(check-equal? (profundidade (list (list (list (list 1))))) 4)   ; quatro níveis