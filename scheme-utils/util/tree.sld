(define-library (util tree)
  (export tree-map)
  (import (scheme base))
  (begin

    ;; Recursive map on a nested list structure.
    (define (tree-map p l)
      (cond ((null? l)
             '())
            ((pair? (car l))
             (cons (tree-map p (car l)) (tree-map p (cdr l))))
            (else
             (cons (p (car l)) (tree-map p (cdr l))))))

    ))

