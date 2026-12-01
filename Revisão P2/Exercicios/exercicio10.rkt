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

;1. soma-max-caminho: devolve a maior soma de um caminho da raiz até uma folha (as chaves são positivas).
(define (soma-max-caminho t)
    (cond
        [(empty? t) 0]
        [else (+ (no-chave t) (max (soma-max-caminho (no-esq t)) (soma-max-caminho (no-dir t))))]))

(check-equal? (soma-max-caminho empty) 0)
(check-equal? (soma-max-caminho t) 32)   ; 8 + 10 + 14 (sempre direita)