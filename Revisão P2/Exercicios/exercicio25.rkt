#lang racket
(require rackunit)

;Lista crescente com reduz-num (parecido com o 2): a decrescente já está na colinha. Esta é a versão ao contrário.

(define (reduz-num f base n)
    (cond
        [(zero? n) base]
        [else (f n (reduz-num f base (sub1 n)))]))

(define (crescente n)
  (reduz-num (λ (k acc) (append acc (list k))) empty n))

(check-equal? (crescente 3) '(1 2 3))