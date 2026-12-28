(define (problem line-481)
  (:domain everyday-agent)
  (:objects towel paracord frying-pan branch binder-clips mirror thermal-blanket hammock carabiners tree-a tree-b - physobj
            camp tree-a-spot tree-b-spot - location
            line-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at towel camp) (placed-at paracord camp) (placed-at frying-pan camp) (placed-at branch camp) (placed-at binder-clips camp) (placed-at mirror camp) (placed-at thermal-blanket camp) (placed-at hammock camp) (placed-at carabiners camp)
    (placed-at tree-a tree-a-spot) (placed-at tree-b tree-b-spot)   ; "the trees are too far apart"
    (has-property branch long)              ; @stated "a long tree branch"
  )
  (:goal (achieved line-up)))
