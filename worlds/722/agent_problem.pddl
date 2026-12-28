(define (problem hair-722)
  (:domain everyday-agent)
  (:objects blanket wet-wipes plastic-bag sunglasses bandana hair - physobj
            park - location
            hair-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at blanket park) (placed-at wet-wipes park) (placed-at plastic-bag park) (placed-at sunglasses park) (placed-at bandana park) (placed-at hair park)
    (has-property bandana small)         ; @stated "your bandana is small, more a decorative item"
  )
  (:goal (achieved hair-up)))
