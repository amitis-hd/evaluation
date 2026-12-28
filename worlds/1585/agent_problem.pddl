(define (problem cutting-1585)
  (:domain everyday-agent)
  (:objects plant-food plastic-bag knife foil milk-carton string cutting soil - physobj
            potting-shed - location
            cutting-housed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at potting-shed)
    (placed-at plant-food potting-shed) (placed-at plastic-bag potting-shed) (placed-at knife potting-shed) (placed-at foil potting-shed) (placed-at milk-carton potting-shed) (placed-at string potting-shed) (placed-at cutting potting-shed)
    (inside soil milk-carton)
    (has-property cutting fragile)       ; @stated "a plant cutting with long, delicate roots"
    (has-property plastic-bag small)     ; @stated "a small, transparent plastic bag"
    (has-property knife blunt)           ; @stated "a blunt steak knife"
    (has-property foil weak)             ; @stated "some flimsy, thin tin foil"
    (has-property milk-carton small)     ; @stated "too small for the size of your plant cutting"
    (has-property plant-food granular)   ; @stated "bulky granulated plant food"
  )
  (:goal (achieved cutting-housed)))
