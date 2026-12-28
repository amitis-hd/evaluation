(define (problem maze-1825)
  (:domain everyday-oracle)
  (:objects sled whistle ski-pole umbrella map can snow - physobj
            field - location
            maze-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at field)
    (placed-at sled field) (placed-at whistle field) (placed-at ski-pole field) (placed-at umbrella field) (placed-at map field) (placed-at can field) (placed-at snow field)
    (has-property sled graspable) (has-property whistle graspable) (has-property ski-pole graspable) (has-property umbrella graspable) (has-property map graspable) (has-property can graspable)
    (has-property ski-pole metal) (has-property can metal)
    (in-state sled broken)               ; @stated "a heavy-duty sled with a warped edge"
    (in-state ski-pole broken)           ; @stated "bent near the bottom"
    (in-state map broken)                ; @stated "a slightly torn geographical map"
    (stylus ski-pole) (maze-goal snow maze-made)   ; @hidden
  )
  (:goal (achieved maze-made)))
