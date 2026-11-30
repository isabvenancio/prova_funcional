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

;3. abb-insere: insere um número numa árvore binária de busca e mantém a propriedade da ABB.
(define (abb-insere t x)
    (cond
        [(empty? t) (no x empty empty)]
        ; chegou num galho vazio, cria um novo nó com empty dos dois lados
        [(> x (no-valor t)) (no (no-valor t) (no-esq t) (abb-insere (no-dir t) x))]
        ;;lado direito, mantem a msm chave e o lado esquerdo intacto e insere x na subarvore da direita
        [(< x (no-valor t)) (no (no-valor t) (abb-insere (no-esq t) x) (no-dir t))]
        ;lado esquerdo, mantem a msm chave e insere x na subarvore esquerda e o lado direito intacto
        [else t]))
        ;t é igual ao nó atual, só devolve t

(check-equal? (abb-insere empty 4) (no 4 empty empty))
(check-equal? (abb-insere (no 5 empty empty) 3) (no 5 (no 3 empty empty) empty))