(define-library (util log)
  (export LOG start-logging end-logging logging?)
  (import (scheme base) (scheme write))

  (begin
    (define *logging* #f)

    (define (start-logging)
      (set! *logging* #t))

    (define (end-logging)
      (set! *logging* #f))

    (define (logging?)
      *logging*)

    (define-syntax LOG
      (syntax-rules ()
        ((log x0 x1 ...)
         (if (logging?)
             (begin
               (display (list x0 x1 ...))
               (newline))))))

    ))

