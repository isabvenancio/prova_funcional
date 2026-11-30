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

;7. map-arvore: recebe uma função f e uma árvore, e devolve a árvore com f aplicada a cada valor. Esse mistura árvore com função como valor, que é bem a cara de prova.
(define (map-arvore f t)
    (cond
        [(empty? t) t]
        [else (no (f (no-valor t)) (map-arvore f (no-esq t)) (map-arvore f (no-dir t)))]))
        ;pega o valor do no atual e aplica a funcao f, ai dps aplica f na esquerda e direita

(check-equal? (map-arvore add1 (no 1 (no 2 empty empty) empty))
              (no 2 (no 3 empty empty) empty))