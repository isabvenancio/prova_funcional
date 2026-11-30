#lang racket
(require rackunit)

;; Devolve a soma de todos os elementos da matriz.
(define (soma-matriz m)
    (cond
        [(empty? m) 0]
        [(list? (first m)) (+ (soma-matriz (first m)) (soma-matriz (rest m)))]
        [else (+ (first m) (soma-matriz (rest m)))]))

(check-equal? (soma-matriz empty) 0)
(check-equal? (soma-matriz (list (list 1 2 3) 
                                (list 4 5 6))) 
21)

;ouu
;; Devolve a soma de todos os números de uma lista aninhada.
; (define (soma lst)
;     (cond
;         [(empty? lst) 0]
;         [(list? (first lst)) (+ (soma (first lst)) (soma (rest lst)))]
;         [else (+ (first lst) (soma (rest lst)))]))

; ;; Devolve a soma de todos os elementos da matriz.
; (define (soma-matriz m)
;     (cond
;         [(empty? m) 0]
;         [else (+ (soma (first m)) (soma-matriz (rest m)))]))

; (check-equal? (soma-matriz empty) 0)
; (check-equal? (soma-matriz (list (list 1 2 3) (list 4 5 6))) 21)