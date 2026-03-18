#lang racket/base
(require racket/path racket/file)
;;; random_haiku.rkt — Nintendo haiku picker (supports Ñ)
;;;
;;; Run:
;;;   racket src/random_haiku.rkt

(define letters
  '#("A" "B" "C" "D" "E" "F" "G" "H" "I" "J" "K" "L" "M"
     "N" "Ñ" "O" "P" "Q" "R" "S" "T" "U" "V" "W" "X" "Y" "Z"))

(define letter (vector-ref letters (random (vector-length letters))))

(define haiku-dir
  (build-path (path-only (path->complete-path (find-system-path 'run-file)))
              ".." "haikus"))

(define path (build-path haiku-dir (string-append letter ".txt")))

(display (string-append "--- " letter " ---\n"))
(display (file->string path))
(newline)
