(define (problem brake-1172)
  (:domain everyday-oracle)
  (:objects clothes-peg tin-can screwdriver leather pliers fishing-line duct-tape bike brake-cable - physobj
            road - location
            brake-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at road)
    (placed-at clothes-peg road) (placed-at tin-can road) (placed-at screwdriver road) (placed-at leather road) (placed-at pliers road) (placed-at fishing-line road) (placed-at duct-tape road) (placed-at bike road)
    (has-property clothes-peg graspable) (has-property tin-can graspable) (has-property screwdriver graspable) (has-property leather graspable) (has-property pliers graspable) (has-property fishing-line graspable) (has-property duct-tape graspable)
    (placed-at brake-cable bike) (has-property brake-cable flexible) (has-property pliers metal) (has-property screwdriver metal) (has-property tin-can metal)
    (has-property duct-tape sticky) (has-property fishing-line thin)
    (in-state bike broken)               ; @stated "The brake on your bike isn't working properly"
    (has-property leather thin)          ; @stated "the piece of leather you have is too thin and small"
    (has-property leather small)         ; @stated "the piece of leather you have is too thin and small"
    (tensions pliers brake-cable)        ; @hidden
    (tightens screwdriver brake-cable brake-fixed)   ; @hidden
  )
  (:goal (achieved brake-fixed)))
