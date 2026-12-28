(define (problem scoop-828)
  (:domain everyday-agent)
  (:objects straw napkin business-card stir-sticks sundae - physobj
            diner - location
            sundae-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at diner)
    (placed-at straw diner) (placed-at napkin diner) (placed-at business-card diner) (placed-at stir-sticks diner) (placed-at sundae diner)
    (has-property business-card small)   ; @stated "a business card that is too small"
    (has-property stir-sticks weak)      ; @stated "flimsy stir sticks"
  )
  (:goal (achieved sundae-eaten)))
