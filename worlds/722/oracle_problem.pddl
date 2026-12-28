(define (problem hair-722)
  (:domain everyday-oracle)
  (:objects blanket wet-wipes plastic-bag sunglasses bandana hair - physobj
            park - location
            hair-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at blanket park) (placed-at wet-wipes park) (placed-at plastic-bag park) (placed-at sunglasses park) (placed-at bandana park) (placed-at hair park)
    (has-property blanket graspable) (has-property wet-wipes graspable) (has-property plastic-bag graspable) (has-property sunglasses graspable) (has-property bandana graspable)
    (has-property plastic-bag flexible) (has-property plastic-bag thin) (has-property wet-wipes weak) (has-property bandana flexible)
    (has-property blanket large) (has-property hair flexible)
    (has-property bandana small)         ; @stated "your bandana is small, more a decorative item"
    (ties-hair plastic-bag hair hair-up) ; @hidden
  )
  (:goal (achieved hair-up)))
