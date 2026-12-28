(define (problem spoon-820)
  (:domain everyday-agent)
  (:objects knife tin-can wire duct-tape soup - physobj
            camp - location
            spoon-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at knife camp) (placed-at tin-can camp) (placed-at wire camp) (placed-at duct-tape camp) (placed-at soup camp)
    (has-property knife blunt)           ; @stated "The Swiss army knife is blunt"
  )
  (:goal (achieved spoon-made)))
