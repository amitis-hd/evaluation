(define (problem cage-573)
  (:domain everyday-agent)
  (:objects cereal-box magazine packing-tape spatula cage waste - physobj
            room - location
            cage-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cereal-box room) (placed-at magazine room) (placed-at packing-tape room) (placed-at spatula room) (placed-at cage room) (placed-at waste cage)
    (has-property waste granular)        ; @stated "densely packed with waste"
  )
  (:goal (achieved cage-clean)))
