(define-library (util array)
  (export array-bounds array->list)
  (import (scheme base))
  (import (srfi 25 multi-dimensional-arrays))
  (begin

    ;; This returns (lo hi ...) where the lo is exclusive and hi is inclusive, ie, the values passed
    ;; to (shape ...).
    (define (array-bounds a)
      (let ((rank (array-rank a)))
        (let loop ((i 0) (bounds '()))
          (if (= i rank)
              (reverse bounds)
              (loop (+ i 1) (cons (array-end a i) (cons (array-start a i) bounds)))))))

    (define (array->list arr)
      ;; ixs are indices of nesting dimensions in reverse order.  this is horribly inefficient.  the
      ;; right way to do it is likely to have a single shared index object that we update before
      ;; every ref.
      (define (descend bounds ixs)
        (if (null? bounds)
            (apply array-ref arr (reverse ixs))
            (let ((a (car bounds))
                  (b (cadr bounds)))
              (let loop ((i a) (ls '()))
                (if (= i b)
                    (reverse ls)
                    (loop (+ i 1)
                          (cons (descend (cddr bounds) (cons i ixs)) ls)))))))
      (descend (array-bounds arr) '()))

    ))
