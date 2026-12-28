(define (problem poster-708)
  (:domain everyday-oracle)
  (:objects broomstick mop tape scarf table poster wall-top - physobj
            library - location
            poster-hung - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at library)
    (placed-at broomstick library) (placed-at mop library) (placed-at tape library) (placed-at scarf library) (placed-at poster library) (placed-at wall-top library) (placed-at table wall-top)
    (high wall-top)                      ; "too high even when standing on the table"
    (has-property broomstick graspable) (has-property mop graspable) (has-property tape graspable) (has-property scarf graspable) (has-property poster graspable)
    (has-property broomstick long) (has-property broomstick rigid) (has-property mop long) (has-property mop rigid) (has-property tape sticky)
    (has-property table supports-weight) (has-property table stable) (has-property poster thin) (has-property poster flexible)
    (has-property scarf long)            ; @stated "a long scarf"
    (has-property scarf flexible)
    (combined-reaches broomstick mop)    ; @hidden
    (hangs poster wall-top poster-hung)  ; @hidden
  )
  (:goal (achieved poster-hung)))
