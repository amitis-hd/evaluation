(define (problem stand-715)
  (:domain everyday-oracle)
  (:objects textbooks bento-box mouse-pad chopping-board table laptop - physobj
            room - location
            laptop-level - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at textbooks room) (placed-at bento-box room) (placed-at mouse-pad room) (placed-at chopping-board room) (placed-at table room) (placed-at laptop table) (on laptop table)
    (has-property textbooks graspable) (has-property bento-box graspable) (has-property mouse-pad graspable) (has-property chopping-board graspable) (has-property laptop graspable)
    (has-property bento-box container) (has-property bento-box rigid) (has-property chopping-board rigid) (has-property chopping-board thin)
    (has-property mouse-pad soft) (has-property laptop fragile) (has-property table supports-weight)
    (has-property table wobbly)          ; @stated "an uneven surface"
    (has-property textbooks soft)        ; @stated "the textbooks are softcover and cannot support the weight"
    (has-property textbooks weak)        ; @stated "the textbooks are softcover and cannot support the weight"
    (stand-top chopping-board)           ; @hidden
    (sturdy-base bento-box)              ; @hidden
    (levelled laptop laptop-level)       ; @hidden
  )
  (:goal (achieved laptop-level)))
