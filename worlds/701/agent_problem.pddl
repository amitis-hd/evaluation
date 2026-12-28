(define (problem note-701)
  (:domain everyday-agent)
  (:objects broom mouse-pad pen rolling-pin spatula bookshelf books shelf-gap note - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at broom room) (placed-at mouse-pad room) (placed-at pen room) (placed-at rolling-pin room) (placed-at spatula room) (placed-at bookshelf room) (placed-at books bookshelf) (placed-at shelf-gap bookshelf)
    (in-gap note shelf-gap) (out-of-reach note)   ; "deep into a tightly filled bookshelf"
    (has-property shelf-gap has-gap)     ; @stated "the narrow gaps between the books"
    (has-property spatula large)         ; @stated "the spatula is too wide for the narrow gaps"
    (in-state broom broken)              ; @stated "a broom without bristles"
  )
  (:goal (holding note)))
