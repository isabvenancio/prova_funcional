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

;intervalo: recebe uma ABB e dois números a e b, e devolve em ordem as chaves entre a e b. O "pulo do gato" é usar a ABB para não descer em lados que não precisam.
(define (intervalo t a b)
    (cond
        [(empty? t) empty]
        [(< (no-chave t) a) (intervalo (no-dir t) a b)]
        ;Como a chave atual já é menor que \(a\), todos os nós na subárvore esquerda também são menores que \(a\)
        [(> (no-chave t) b) (intervalo (no-esq t) a b)]
        ;Como a chave atual é maior que \(b\), todos os nós na subárvore direita também são maiores.
        [else (append (intervalo (no-esq t) a b)(list (no-chave t))(intervalo (no-dir t) a b))]))
        ;em-ordem: Quando \(a \le \text{chave} \le b\), a função faz um percurso em-ordem (in-order)

(check-equal? (intervalo t 3 10) '(3 6 8 10))
(check-equal? (intervalo t 1 14) '(1 3 6 8 10 14))
(check-equal? (intervalo t 20 30) empty)

;nao saberia fazer