(define (problem trash-1093)
  (:domain everyday-agent)
  (:objects clock calculator gloves textbooks stapler box trash - physobj
            kitchen - location
            trash-compacted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at clock kitchen) (placed-at calculator kitchen) (placed-at gloves kitchen) (placed-at textbooks kitchen) (placed-at stapler kitchen) (placed-at box kitchen) (placed-at trash kitchen)
    (has-property box weak)              ; @stated "the box is not sturdy enough to withhold the pressure"
  )
  (:goal (achieved trash-compacted)))
