(define (problem signal-1078)
  (:domain everyday-oracle)
  (:objects binoculars water-bottle bandana hairbrush glow-sticks whistle foil sunscreen - physobj
            trail - location
            seen heard - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at binoculars trail) (placed-at water-bottle trail) (placed-at bandana trail) (placed-at hairbrush trail) (placed-at glow-sticks trail) (placed-at whistle trail) (placed-at foil trail) (placed-at sunscreen trail)
    (has-property binoculars graspable) (has-property water-bottle graspable) (has-property bandana graspable) (has-property hairbrush graspable) (has-property glow-sticks graspable) (has-property whistle graspable) (has-property foil graspable) (has-property sunscreen graspable)
    (has-property foil flexible) (has-property foil metal) (has-property bandana flexible) (has-property water-bottle container) (has-property sunscreen liquid)
    (has-property water-bottle porous)   ; @stated "The water bottle is opaque"
    (glows-when-cracked glow-sticks seen)   ; @hidden
    (loud whistle heard)                 ; @hidden
  )
  (:goal (and (achieved seen) (achieved heard))))
