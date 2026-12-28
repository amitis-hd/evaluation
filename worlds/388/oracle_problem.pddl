(define (problem bracket-388)
  (:domain everyday-oracle)
  (:objects egg toy-hammer rubber-cement screwdriver chalk tablecloth powdered-milk post-its spoon curtain-rod bracket hole - physobj
            room - location
            rod-reattached - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at egg room) (placed-at toy-hammer room) (placed-at rubber-cement room) (placed-at screwdriver room)
    (placed-at chalk room) (placed-at tablecloth room) (placed-at powdered-milk room) (placed-at post-its room)
    (placed-at spoon room) (placed-at curtain-rod room) (placed-at bracket room) (placed-at hole room)
    (has-property egg graspable) (has-property toy-hammer graspable) (has-property rubber-cement graspable)
    (has-property screwdriver graspable) (has-property chalk graspable) (has-property tablecloth graspable)
    (has-property powdered-milk graspable) (has-property post-its graspable) (has-property spoon graspable)
    (has-property bracket graspable) (has-property rubber-cement sticky) (has-property chalk soft)
    (has-property post-its thin) (has-property post-its sticky) (has-property egg fragile) (has-property powdered-milk granular)
    (has-property hole has-gap)           ; @stated "torn from the ceiling leaving a hole"
    (plugs chalk hole)                    ; @hidden
    (plugs-when-folded post-its hole)     ; @hidden
    (fastens screwdriver hole rod-reattached)   ; @hidden
    (mounts bracket hole rod-reattached)        ; @hidden
  )
  (:goal (achieved rod-reattached)))
