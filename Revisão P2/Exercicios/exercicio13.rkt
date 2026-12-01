#lang racket
(require rackunit)
(struct no (chave esq dir) #:transparent)
;;        8
;;      /   \
;;     3     10
;;    / \      \
;;   1   6      14
(define t (no 8 (no 3 (no 1 empty empty) (no 6 empty empty))
                (no 10 empty (no 14 empty empty))))

;4. poda: devolve a árvore sem as folhas.
(define (poda t)
    (cond
        [(empty? t) empty] ;arvore vazia
        [(and (empty? (no-esq t))(empty (no-dir t))) empty];o nó é uma folha (filhos dir e esq vazios)
        [else (no (no-chave t) (poda (no-esq t))(poda (no-dir t)))])) ;o no tem pelo menos um filho
        ;mantem o valor desse nó, constroi a nova subarvore esq e dir (sem folhas)