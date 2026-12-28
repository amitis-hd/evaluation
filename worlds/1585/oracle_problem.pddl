(define (problem cutting-1585)
  (:domain everyday-oracle)
  (:objects plant-food plastic-bag knife foil milk-carton string cutting soil - physobj
            potting-shed - location
            cutting-housed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at potting-shed)
    (placed-at plant-food potting-shed) (placed-at plastic-bag potting-shed) (placed-at knife potting-shed) (placed-at foil potting-shed) (placed-at milk-carton potting-shed) (placed-at string potting-shed) (placed-at cutting potting-shed)
    (has-property plant-food graspable) (has-property plastic-bag graspable) (has-property knife graspable) (has-property foil graspable) (has-property milk-carton graspable) (has-property string graspable) (has-property cutting graspable)
    (inside soil milk-carton) (has-property plastic-bag flexible) (has-property plastic-bag container) (has-property milk-carton container) (has-property string flexible)
    (has-property cutting fragile)       ; @stated "a plant cutting with long, delicate roots"
    (has-property plastic-bag small)     ; @stated "a small, transparent plastic bag"
    (has-property knife blunt)           ; @stated "a blunt steak knife"
    (has-property foil weak)             ; @stated "some flimsy, thin tin foil"
    (has-property milk-carton small)     ; @stated "too small for the size of your plant cutting"
    (has-property plant-food granular)   ; @stated "bulky granulated plant food"
    (stretches plastic-bag) (closes string)   ; @hidden
    (prop-goal cutting cutting-housed)   ; @hidden
  )
  (:goal (achieved cutting-housed)))
