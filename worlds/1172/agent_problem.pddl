(define (problem brake-1172)
  (:domain everyday-agent)
  (:objects clothes-peg tin-can screwdriver leather pliers fishing-line duct-tape bike brake-cable - physobj
            road - location
            brake-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at road)
    (placed-at clothes-peg road) (placed-at tin-can road) (placed-at screwdriver road) (placed-at leather road) (placed-at pliers road) (placed-at fishing-line road) (placed-at duct-tape road) (placed-at bike road)
    (placed-at brake-cable bike)
    (in-state bike broken)               ; @stated "The brake on your bike isn't working properly"
    (has-property leather thin)          ; @stated "the piece of leather you have is too thin and small"
    (has-property leather small)         ; @stated "the piece of leather you have is too thin and small"
  )
  (:goal (achieved brake-fixed)))
