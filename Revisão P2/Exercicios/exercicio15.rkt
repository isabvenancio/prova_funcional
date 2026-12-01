#lang racket
(require rackunit)

;6. Matriz com funções como valor: faça transposta (troca linhas por colunas) e escala (multiplica toda a matriz por k), sem recursão explícita.
(define (transposta m)
    (apply map list m))

(apply map list '((1 2 3) (4 5 6))) = (map list '(1 2 3) '(4 5 6))

(define (escala k m)
    (map (lambda (linha) (map (lambda (x) (* k x)) linha)) m))
    ;map externo percorre as linhas
    ;map interno percorre os numeros da linha (x) e multiplica k por x e devolve na nova linha

(check-equal? (transposta '((1 2 3) (4 5 6))) '((1 4) (2 5) (3 6)))
(check-equal? (escala 2 '((1 2) (3 4))) '((2 4) (6 8)))