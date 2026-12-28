(define (problem suitcase-1237)
  (:domain everyday-agent)
  (:objects string hair-tie eraser belt nail-file shoelace paperclip suitcase zipper-pulls - physobj
            room - location
            case-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at string room) (placed-at hair-tie room) (placed-at eraser room) (placed-at belt room) (placed-at nail-file room) (placed-at shoelace room) (placed-at paperclip room) (placed-at suitcase room)
    (placed-at zipper-pulls suitcase)
    (in-state suitcase broken)           ; @stated "The lock on your suitcase is broken"
    (has-property suitcase large)        ; @stated "a large industrial-size one"
    (has-property belt short)            ; @stated "the belt won't wrap completely around it"
  )
  (:goal (achieved case-secured)))
