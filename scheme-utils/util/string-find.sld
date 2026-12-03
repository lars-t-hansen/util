;; "string-find" was moved into string.

(define-library (util string-find)
  (export string-find)
  (import (scheme base))
  (import (only (util string) string-find)))

