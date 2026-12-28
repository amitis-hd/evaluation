(define (problem note-701)
  (:domain everyday-oracle)
  (:objects broom mouse-pad pen rolling-pin spatula bookshelf books shelf-gap note - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at broom room) (placed-at mouse-pad room) (placed-at pen room) (placed-at rolling-pin room) (placed-at spatula room) (placed-at bookshelf room) (placed-at books bookshelf) (placed-at shelf-gap bookshelf)
    (in-gap note shelf-gap) (out-of-reach note)   ; "deep into a tightly filled bookshelf"
    (has-property broom graspable) (has-property mouse-pad graspable) (has-property pen graspable) (has-property rolling-pin graspable) (has-property spatula graspable) (has-property books graspable) (has-property note graspable)
    (has-property broom long) (has-property broom rigid) (has-property pen thin) (has-property pen rigid) (has-property spatula metal)
    (has-property spatula thin) (has-property rolling-pin rigid) (has-property mouse-pad flexible) (has-property note thin)
    (has-property shelf-gap has-gap)     ; @stated "the narrow gaps between the books"
    (has-property spatula large)         ; @stated "the spatula is too wide for the narrow gaps"
    (in-state broom broken)              ; @stated "a broom without bristles"
    (fits-gap pen shelf-gap)             ; @hidden
    (packs books shelf-gap)              ; @hidden
  )
  (:goal (holding note)))
