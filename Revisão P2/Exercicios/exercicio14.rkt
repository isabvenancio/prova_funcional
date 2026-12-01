#lang racket
(require rackunit)

;5. soma-prof: soma os números de uma lista aninhada, multiplicando cada um pela profundidade em que 
;está (o nível de fora é 1). Aqui entra uma função de apoio que carrega a profundidade como parâmetro, um truque bem comum em prova.
(define (soma-prof-aux lst profundidade)
    (cond
        [(empty? lst) 0]
        [(list? (first lst)) (+ (soma-prof-aux (first lst)(add1 profundidade))(soma-prof-aux (rest lst) profundidade))]
        ;[(list? (first lst)) (max (add1 (profundidade (first lst)))(profundidade (rest lst)))]
        [else (+ (* (first lst) profundidade) (soma-prof-aux (rest lst) profundidade))]))
        ;[else (first lst)(profundidade (rest lst))]))

(define (soma-prof lst)
    (soma-prof-aux lst 1))

(check-equal? (soma-prof empty) 0)
(check-equal? (soma-prof '(1 (2 (3)))) 14)   ; 1*1 + 2*2 + 3*3