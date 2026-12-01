#lang racket
(require rackunit)

(define (matriz? lst)
;; #t se todas as linhas de m são listas com exatamente n elementos.
    (define (linhas-com-tamanho? m n)
        (cond
            [(empty? m) #t]
            [else (and (list? (first m))(= (length (first m)) n)(linhas-com-tamanho? (rest m) n))]))

    (cond
        [(empty? lst) #t]
        [(list? (first lst)) (linhas-com-tamanho? lst (length (first lst)))]
        [else #f]))

(define (diagonal-principal m)
    (cond
        [(empty? m) empty]
        [else (cons (list-ref (first m) (- (length (first m)) (length m))) (diagonal-principal (rest m)))]))

;Matriz quadrada? · traço (parecidos com L7 e L10): usam o matriz? e o diag-principal que já estão na colinha.
(define (quadrada? m)
    (and (matriz? m) (or (empty? m) (= (length m) (length (first m))))))

(define (traco m) (apply + (diagonal-principal m)))

(check-equal? (quadrada? '((1 2) (3 4))) #t)
(check-equal? (quadrada? '((1 2 3) (4 5 6))) #f)
(check-equal? (traco '((1 2 3) (4 5 6) (7 8 9))) 15)