(define (problem backboard-1353)
  (:domain everyday-oracle)
  (:objects plywood trampoline basketball shoes pool-noodle water-bottle yoga-strap hoop-pole - physobj
            court - location
            board-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at court)
    (placed-at plywood court) (placed-at trampoline court) (placed-at basketball court) (placed-at shoes court) (placed-at pool-noodle court) (placed-at water-bottle court) (placed-at yoga-strap court)
    (has-property plywood graspable) (has-property trampoline graspable) (has-property basketball graspable) (has-property shoes graspable) (has-property pool-noodle graspable) (has-property water-bottle graspable) (has-property yoga-strap graspable)
    (placed-at hoop-pole court) (has-property yoga-strap flexible) (has-property yoga-strap long) (has-property plywood rigid) (has-property plywood large)
    (has-property pool-noodle soft) (has-property trampoline flexible)
    (in-state hoop-pole broken)          ; @stated "the backboard breaks"
    (in-state plywood broken)            ; @stated "a ragged, hole-ridden plywood board"
    (ties-to yoga-strap plywood)         ; @hidden
    (hoists yoga-strap)                  ; @hidden
    (board-candidate plywood)            ; @hidden
    (rim-site hoop-pole board-up)        ; @hidden
  )
  (:goal (achieved board-up)))
