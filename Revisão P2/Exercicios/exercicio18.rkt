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

;Nós internos (parecido com L1, quantidade de nós): conta só os nós que não são folha.
(define (internos t)
    (cond
        [(empty? t) 0]
        [(and (empty? (no-esq t))(empty? (no-dir t))) 0]
        [else (add1 (+ (internos (no-esq t))(internos (no-dir t))))]))
    
(check-equal? (internos t) 3)   ; 8, 3, 10