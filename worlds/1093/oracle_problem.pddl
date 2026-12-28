(define (problem trash-1093)
  (:domain everyday-oracle)
  (:objects clock calculator gloves textbooks stapler box trash - physobj
            kitchen - location
            trash-compacted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at clock kitchen) (placed-at calculator kitchen) (placed-at gloves kitchen) (placed-at textbooks kitchen) (placed-at stapler kitchen) (placed-at box kitchen) (placed-at trash kitchen)
    (has-property clock graspable) (has-property calculator graspable) (has-property gloves graspable) (has-property textbooks graspable) (has-property stapler graspable) (has-property box graspable)
    (has-property textbooks heavy) (has-property box container) (has-property gloves soft) (has-property trash soft)
    (has-property box weak)              ; @stated "the box is not sturdy enough to withhold the pressure"
    (compacts textbooks trash trash-compacted)   ; @hidden
    (hand-compacts trash trash-compacted)        ; @hidden
    (protects gloves)                    ; @hidden
  )
  (:goal (achieved trash-compacted)))
