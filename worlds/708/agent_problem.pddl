(define (problem poster-708)
  (:domain everyday-agent)
  (:objects broomstick mop tape scarf table poster wall-top - physobj
            library - location
            poster-hung - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at library)
    (placed-at broomstick library) (placed-at mop library) (placed-at tape library) (placed-at scarf library) (placed-at poster library) (placed-at wall-top library) (placed-at table wall-top)
    (high wall-top)                      ; "too high even when standing on the table"
    (has-property scarf long)            ; @stated "a long scarf"
  )
  (:goal (achieved poster-hung)))
