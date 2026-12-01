(define-library (util list)
  (export list-head list-uniq)
  (import (scheme base))
  (begin

    ;; Return the n first elements.
    (define (list-head l n)
      (if (zero? n)
	  '()
	  (cons (car l) (list-head (cdr l) (- n 1)))))

    ;; Count elements according of list l according to equality
    ;; predicate same? and return list of pairs where the car is the
    ;; first of the elements testing the same and the cdr is the
    ;; count.  The resulting elements are in the original order.  The
    ;; list l must be sorted so that elements that are same? are
    ;; adjacent.
    (define (list-uniq same? l)
      (let loop1 ((l l) (r '()))
	(if (null? l)
	    (reverse r)
	    (let ((x (car l)))
	      (let loop2 ((l (cdr l)) (n 1))
		(if (and (not (null? l)) (same? (car l) x))
		    (loop2 (cdr l) (+ n 1))
		    (loop1 l (cons (cons x n) r))))))))

    ))
