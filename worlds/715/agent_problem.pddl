(define (problem stand-715)
  (:domain everyday-agent)
  (:objects textbooks bento-box mouse-pad chopping-board table laptop - physobj
            room - location
            laptop-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at textbooks room) (placed-at bento-box room) (placed-at mouse-pad room) (placed-at chopping-board room) (placed-at table room) (placed-at laptop table) (on laptop table)
    (has-property table wobbly)          ; @stated "an uneven surface"
    (has-property textbooks soft)        ; @stated "the textbooks are softcover and cannot support the weight"
    (has-property textbooks weak)        ; @stated "the textbooks are softcover and cannot support the weight"
  )
  (:goal (achieved laptop-level)))
