#lang racket
(require rackunit)

(define (maior lst)
  (cond
    [(empty? (rest lst))
        (cond 
            [(list? (first lst)) (maior (first lst))];;como a lista é vazia, o primeiro da lista sera o maior
            [else (first lst)])]
    [(list? (first lst)) (max (maior (first lst)) (maior (rest lst)))]
    [else (max (first lst) (maior (rest lst)))]))

(check-equal? (maior (list 3)) 3)
(check-equal? (maior (list 1 5 2)) 5)
(check-equal? (maior (list 1 (list 2 (list 9) 4) (list 7) 3)) 9)
(check-equal? (maior (list (list -5 -2) -9)) -2)

(define (achata lst)
    (cond 
        [(empty? lst) lst]; é vazia
        [(list? (first lst)) (append (achata (first lst))(achata (rest lst)))] ; o primeiro é uma lista
        [else (cons (first lst)(achata (rest lst)))])) ; o primeiro é um numero

(define (maior* lst)
    (define plana (achata lst)) ;;chama a função para aplainar a lista (lista simples)
    (foldr max (first plana) (rest plana))) ;;o foldr com max aplica de dois em dois, da direita pra esquerda

; (foldr max 1 '(2 9 4 7 3))
; = (max 2 (max 9 (max 4 (max 7 (max 3 1)))))
; = 9
(check-equal? (maior* (list 3)) 3)
(check-equal? (maior* (list 1 5 2)) 5)
(check-equal? (maior* (list 1 (list 2 (list 9 empty) 4) (list 7) 3)) 9)
(check-equal? (maior* (list (list -5 -2) -9)) -2)


; map (transformar elementos)
; Aplica uma função a cada elemento de uma lista e devolve uma nova lista com os resultados


; filter (selecionar elementos)
; Mantém apenas os elementos que satisfazem uma condição (predicado que retorna verdadeiro ou falso).


; foldr (reduzir / acumular da direita para a esquerda)
; Combina os elementos de uma lista em um único valor (ou em outra estrutura), começando pelo valor inicial (base) e combinando da direita para a esquerda.