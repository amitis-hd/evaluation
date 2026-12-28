(define (problem stand-899)
  (:domain everyday-agent)
  (:objects sanitizer mug book pencil safety-pin keys mirror glasses sticky-notes smartphone - physobj
            room - location
            phone-standing - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at sanitizer room) (placed-at mug room) (placed-at book room) (placed-at pencil room) (placed-at safety-pin room) (placed-at keys room) (placed-at mirror room) (placed-at glasses room) (placed-at sticky-notes room) (placed-at smartphone room)
    (has-property sticky-notes soft)     ; @stated "The stack of sticky notes is too soft and collapses"
  )
  (:goal (achieved phone-standing)))
