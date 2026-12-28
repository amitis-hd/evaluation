(define (problem rain-1010)
  (:domain everyday-oracle)
  (:objects straw-hat football cups pole-a pole-b grill mower-bag kiddie-pool shears string - physobj
            shed garden - location
            rain-collected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at shed)
    (placed-at straw-hat shed) (placed-at football shed) (placed-at cups shed) (placed-at pole-a shed) (placed-at pole-b shed) (placed-at grill shed) (placed-at mower-bag shed) (placed-at kiddie-pool shed) (placed-at shears shed) (placed-at string shed)
    (has-property straw-hat graspable) (has-property football graspable) (has-property cups graspable) (has-property pole-a graspable) (has-property pole-b graspable) (has-property grill graspable) (has-property mower-bag graspable) (has-property kiddie-pool graspable) (has-property shears graspable) (has-property string graspable)
    (has-property kiddie-pool container) (has-property kiddie-pool waterproof) (has-property cups container) (has-property mower-bag porous)
    (has-property pole-a long) (has-property pole-b long) (has-property shears sharp) (has-property string flexible) (has-property string long)
    (has-property kiddie-pool small)     ; @stated "a small plastic kiddie pool"
    (has-property straw-hat porous)      ; @stated "The hat is a straw hat"
    (has-property football small)        ; @stated "the football is too small to hold a lot of water"
    (has-property grill has-gap)         ; @stated "the barbecue grill has holes"
    (has-property cups small)            ; @stated "the plastic cups cannot catch much water"
    (in-the-open garden)                 ; @hidden
    (catches-rain kiddie-pool rain-collected)   ; @hidden
  )
  (:goal (achieved rain-collected)))
