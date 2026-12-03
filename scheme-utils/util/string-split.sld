;; "string-split" was moved into string.

(define-library (util string-split)
  (export string-split)
  (import (scheme base))
  (import (only (util string) string-split)))
