(define (problem oil-1453)
  (:domain everyday-oracle)
  (:objects milk-cartons rubber-bands cork strainer foil oil-pan oil - physobj
            kitchen - location
            oil-stored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at milk-cartons kitchen) (placed-at rubber-bands kitchen) (placed-at cork kitchen) (placed-at strainer kitchen) (placed-at foil kitchen) (placed-at oil-pan kitchen)
    (has-property milk-cartons graspable) (has-property rubber-bands graspable) (has-property cork graspable) (has-property strainer graspable) (has-property foil graspable) (has-property oil-pan graspable)
    (inside oil oil-pan) (has-property oil liquid) (has-property oil-pan container) (has-property milk-cartons container) (has-property milk-cartons openable)
    (has-property milk-cartons waterproof) (has-property rubber-bands flexible) (has-property cork soft)
    (in-state milk-cartons folded)       ; @stated "collapsed empty milk cartons"
    (has-property strainer porous)       ; @stated "the pasta strainer has large holes that would let the oil through"
    (has-property foil thin)             ; @stated "the aluminum foil is too thin to hold the oil without spilling"
    (store-goal milk-cartons oil-stored) ; @hidden
  )
  (:goal (achieved oil-stored)))
