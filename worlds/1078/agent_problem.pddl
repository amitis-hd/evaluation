(define (problem signal-1078)
  (:domain everyday-agent)
  (:objects binoculars water-bottle bandana hairbrush glow-sticks whistle foil sunscreen - physobj
            trail - location
            seen heard - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at binoculars trail) (placed-at water-bottle trail) (placed-at bandana trail) (placed-at hairbrush trail) (placed-at glow-sticks trail) (placed-at whistle trail) (placed-at foil trail) (placed-at sunscreen trail)
    (has-property water-bottle porous)   ; @stated "The water bottle is opaque"
  )
  (:goal (and (achieved seen) (achieved heard))))
