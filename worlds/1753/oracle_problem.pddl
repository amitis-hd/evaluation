(define (problem plant-1753)
  (:domain everyday-oracle)
  (:objects cloth newspapers skateboard broom plastic-bag duct-tape plant-pot - physobj
            house car - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at house)
    (placed-at cloth house) (placed-at newspapers house) (placed-at skateboard house) (placed-at broom house) (placed-at plastic-bag house) (placed-at duct-tape house) (placed-at plant-pot house)
    (has-property cloth graspable) (has-property newspapers graspable) (has-property skateboard graspable) (has-property broom graspable) (has-property plastic-bag graspable) (has-property duct-tape graspable)
    (has-property plant-pot heavy) (has-property plant-pot fragile) (has-property cloth flexible) (has-property cloth large)
    (has-property plant-pot tall)        ; @stated "a tall rubber plant in a heavier-than-usual ceramic pot"
    (has-property newspapers weak)       ; @stated "old disintegrating newspapers which can't support the weight"
    (has-property skateboard wobbly)     ; @stated "too unstable to bear the plant pot"
    (has-property plastic-bag small)     ; @stated "a small-sized thin plastic bag insufficient to contain the pot"
    (has-property duct-tape weak)        ; @stated "a roll of duct tape with limited adhesion strength"
    (drags cloth plant-pot)              ; @hidden
  )
  (:goal (placed-at plant-pot car)))
