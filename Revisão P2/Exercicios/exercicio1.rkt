#lang racket
(require rackunit)

(struct no (valor esq dir) #:transparent)

;;        5
;;      /   \
;;     3     8
;;    /     / \
;;   1     7   9
(define t (no 5 (no 3 (no 1 empty empty) empty)
                (no 8 (no 7 empty empty) (no 9 empty empty))))

;1. soma-folhas: recebe uma árvore binária e devolve a soma dos valores das folhas (nós sem filhos).
(define (soma-folhas t)
    (cond
        [(empty? t) 0]
        ;Árvore vazia não tem folhas, então soma 0
        [(and (empty? (no-esq t))(empty? (no-dir t))) (no-valor t)]
        ;É uma folha (ambos os filhos são vazios), então da o valor dessa folha
        [else (+ (soma-folhas (no-esq t))(soma-folhas (no-dir t)))]))
        ;É um nó interno, soma as folhas da subárvore esquerda e da direita
        

(define t2 (no 6 empty empty))
(check-equal? (soma-folhas t2) 6)
(check-equal? (soma-folhas empty) 0)
(check-equal? (soma-folhas t) 17)