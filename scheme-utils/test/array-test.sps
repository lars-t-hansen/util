;; -*- mode: scheme -*-

(import (scheme base) (scheme write))
(import (srfi 25 multi-dimensional-arrays))
(import (test harness))

(import (util array))

(let* ((s (shape 1 3 2 4))
       (a (make-array s 3)))
  (check (array-bounds a) '(1 3 2 4)))

(let* ((s (shape 0 5))
       (a (make-array s 0)))
  (do ((i 1 (+ i 1)))
      ((>= i 5))
    (array-set! a i i))
  (let ((l (array->list a)))
    (check l '(0 1 2 3 4))))

(let* ((s (shape 1 4 7 9))
       (a (make-array s 0)))
  (do ((i 1 (+ i 1)))
      ((= i 4))
    (do ((j 7 (+ j 1)))
        ((= j 9))
      (array-set! a i j (+ (* i 10) j))))
  (let ((l (array->list a)))
    (check l '((17 18) (27 28) (37 38)))))

(display "  array-test OK")
(newline)
