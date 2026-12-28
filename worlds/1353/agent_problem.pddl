(define (problem backboard-1353)
  (:domain everyday-agent)
  (:objects plywood trampoline basketball shoes pool-noodle water-bottle yoga-strap hoop-pole - physobj
            court - location
            board-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at court)
    (placed-at plywood court) (placed-at trampoline court) (placed-at basketball court) (placed-at shoes court) (placed-at pool-noodle court) (placed-at water-bottle court) (placed-at yoga-strap court)
    (placed-at hoop-pole court)
    (in-state hoop-pole broken)          ; @stated "the backboard breaks"
    (in-state plywood broken)            ; @stated "a ragged, hole-ridden plywood board"
  )
  (:goal (achieved board-up)))
