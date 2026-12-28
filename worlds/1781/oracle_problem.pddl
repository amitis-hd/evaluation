(define (problem solar-1781)
  (:domain everyday-oracle)
  (:objects glasses goggles straw plate-pieces spoon foil egg - physobj
            beach - location
            egg-fried - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at glasses beach) (placed-at goggles beach) (placed-at straw beach) (placed-at plate-pieces beach) (placed-at spoon beach) (placed-at foil beach) (placed-at egg beach)
    (has-property glasses graspable) (has-property goggles graspable) (has-property straw graspable) (has-property plate-pieces graspable) (has-property spoon graspable) (has-property foil graspable) (has-property egg graspable)
    (has-property spoon metal) (has-property egg fragile) (has-property plate-pieces sharp)
    (has-property glasses rigid)         ; @stated "a pair of eyeglasses with thick bifocal lenses"
    (has-property goggles weak)          ; @stated "swimmers' goggles with anti-glare protection"
    (in-state foil broken)               ; @stated "the aluminum foil is all crumpled up and torn apart"
    (lens glasses) (pan spoon) (egg-of egg) (fry-goal egg-fried)   ; @hidden
  )
  (:goal (achieved egg-fried)))
