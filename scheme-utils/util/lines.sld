;; "lines" was moved into io as "read-lines"

(define-library (util lines)
  (export (rename read-lines lines))
  (import (scheme base))
  (import (util io)))
