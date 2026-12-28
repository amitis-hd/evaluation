(define (problem scoop-828)
  (:domain everyday-oracle)
  (:objects straw napkin business-card stir-sticks sundae - physobj
            diner - location
            sundae-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at diner)
    (placed-at straw diner) (placed-at napkin diner) (placed-at business-card diner) (placed-at stir-sticks diner) (placed-at sundae diner)
    (has-property straw graspable) (has-property napkin graspable) (has-property business-card graspable) (has-property stir-sticks graspable)
    (has-property straw long) (has-property napkin absorbent) (has-property napkin soft) (has-property business-card thin) (has-property sundae soft)
    (has-property business-card small)   ; @stated "a business card that is too small"
    (has-property stir-sticks weak)      ; @stated "flimsy stir sticks"
    (scoops-when-modified straw sundae-eaten)   ; @hidden
  )
  (:goal (achieved sundae-eaten)))
