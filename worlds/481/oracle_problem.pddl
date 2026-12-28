(define (problem line-481)
  (:domain everyday-oracle)
  (:objects towel paracord frying-pan branch binder-clips mirror thermal-blanket hammock carabiners tree-a tree-b - physobj
            camp tree-a-spot tree-b-spot - location
            line-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at towel camp) (placed-at paracord camp) (placed-at frying-pan camp) (placed-at branch camp) (placed-at binder-clips camp) (placed-at mirror camp) (placed-at thermal-blanket camp) (placed-at hammock camp) (placed-at carabiners camp)
    (placed-at tree-a tree-a-spot) (placed-at tree-b tree-b-spot)   ; "the trees are too far apart"
    (has-property towel graspable) (has-property paracord graspable) (has-property frying-pan graspable) (has-property branch graspable) (has-property binder-clips graspable) (has-property mirror graspable) (has-property thermal-blanket graspable) (has-property hammock graspable) (has-property carabiners graspable)
    (has-property paracord flexible) (has-property paracord long) (has-property hammock flexible) (has-property hammock long)
    (has-property carabiners metal) (has-property carabiners hook-shaped) (has-property binder-clips small) (has-property frying-pan metal)
    (has-property thermal-blanket flexible) (has-property thermal-blanket thin) (has-property tree-a tall) (has-property tree-b tall)
    (has-property branch long)              ; @stated "a long tree branch"
    (bridges branch tree-a tree-b)          ; @hidden
    (bridges branch tree-b tree-a)          ; @hidden
    (line-cord paracord line-up)            ; @hidden
  )
  (:goal (achieved line-up)))
