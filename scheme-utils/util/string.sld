(define-library (util string)
  (export string-find string-split)
  (import (scheme base))
  (begin

    ;; Find char c in string s.  Returns index or #f.
    (define (string-find s c)
      (let loop ((i 0))
        (cond ((= i (string-length s))     #f)
              ((char=? (string-ref s i) c) i)
              (else                        (loop (+ i 1))))))

    ;; Split strings by char c.  Returns list of substrings.  Returns
    ;; a list of length 1 if s="".
    (define (string-split s c)
      (if (string=? s "")
	  (list s)
	  (let loop ((i 0) (start 0) (ss '()))
	    (cond ((= i (string-length s))
		   (reverse (cons (substring s start i) ss)))
		  ((char=? (string-ref s i) c)
		   (loop (+ i 1) (+ i 1) (cons (substring s start i) ss)))
		  (else
		   (loop (+ i 1) start ss))))))

    ))

