;; -*- mode: scheme -*-

(import (scheme base) (scheme write))
(import (test harness))

(import (util string))

(check (string-split "" #\-) '(""))
(check (string-split ",a," #\,) '("" "a" ""))
(check (string-split "a,b,c," #\,) '("a" "b" "c" ""))

(check (string-find "" #\-) #f)
(check (string-find "a" #\-) #f)
(check (string-find "abcde" #\a) 0)
(check (string-find "abcde" #\c) 2)
(check (string-find "abcde" #\e) 4)

(display "  string-test OK")
(newline)
