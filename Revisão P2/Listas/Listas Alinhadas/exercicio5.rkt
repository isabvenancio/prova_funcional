#lang racket
(require rackunit)

;matrizes
(list (list 1 2 3)      ; linha 0
      (list 4 5 6)      ; linha 1
      (list 7 8 9))     ; linha 2

;Uma matriz pode ser representada como uma lista de listas, onde cada linha é uma lista. 
(define (soma-linhas m)
    (cond
        [(empty? m) empty]
        [else (cons (apply + (first m)) (soma-linhas (rest m)))]))

(check-equal? (soma-linhas empty) empty)
(check-equal? (soma-linhas (list (list 1 2 3) 
                                (list 4 5 6))) 
(list 6 15))


;;ouu
; ;; Devolve a soma de todos os números de uma lista aninhada.
; (define (soma lst)
;     (cond
;         [(empty? lst) 0]
;         [(list? (first lst)) (+ (soma (first lst)) (soma (rest lst)))]
;         [else (+ (first lst) (soma (rest lst)))]))

; ;; Devolve a lista com a soma dos elementos de cada linha da matriz.
; (define (soma-linhas m)
;     (cond
;         [(empty? m) empty]
;         [else (cons (soma (first m)) (soma-linhas (rest m)))]))

; (check-equal? (soma-linhas empty) empty)
; (check-equal? (soma-linhas (list (list 1 2 3) (list 4 5 6))) (list 6 15))