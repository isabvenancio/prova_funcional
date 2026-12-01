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

;3. balanceada?: verifica se, em todos os nós, a altura das duas subárvores difere em no máximo 1.
(define (altura-arv t)
    (cond
        [(empty? t) 0]
        [else (add1 (max (altura-arv (no-esq t)) (altura-arv (no-dir t))))]))

(define (balanceada? t)
    (cond
        [(empty? t) #t]
        [else (and (<= (abs (- (altura-arv (no-esq t)) (altura-arv (no-dir t)))) 1) (balanceada? (no-esq t)) (balanceada? (no-dir t)))]))
        ;abs é numero absoluto;
        ;(<= (abs (- ...)) 1): Calcula a altura da esquerda e da direita usando a sua função altura-arv, pega o valor absoluto (abs) da diferença e garante que seja menor ou igual a 1.
        ;o and garante que tanto (no-esq t) quanto (no-dir t) também sejam balanceados.

(check-equal? (balanceada? t) #t)
(check-equal? (balanceada? (no 1 empty (no 2 empty (no 3 empty empty)))) #f)