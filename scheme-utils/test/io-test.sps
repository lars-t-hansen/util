;; -*- mode: scheme -*-

(import (scheme base) (scheme write) (scheme file))
(import (test harness))

(import (util io))

(let ((inp (open-input-file "/dev/null")))
  (check (read-lines inp) '()))

(let ((inp (open-input-file "read-lines-test.txt")))
  (check (read-lines inp) '("hi" "there")))

(with-input-from-file "read-lines-test.txt"
  (lambda ()
    (check (read-lines) '("hi" "there"))))

(display "  io-test OK")
(newline)
