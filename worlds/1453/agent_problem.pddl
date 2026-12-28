(define (problem oil-1453)
  (:domain everyday-agent)
  (:objects milk-cartons rubber-bands cork strainer foil oil-pan oil - physobj
            kitchen - location
            oil-stored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at milk-cartons kitchen) (placed-at rubber-bands kitchen) (placed-at cork kitchen) (placed-at strainer kitchen) (placed-at foil kitchen) (placed-at oil-pan kitchen)
    (inside oil oil-pan)
    (in-state milk-cartons folded)       ; @stated "collapsed empty milk cartons"
    (has-property strainer porous)       ; @stated "the pasta strainer has large holes that would let the oil through"
    (has-property foil thin)             ; @stated "the aluminum foil is too thin to hold the oil without spilling"
  )
  (:goal (achieved oil-stored)))
