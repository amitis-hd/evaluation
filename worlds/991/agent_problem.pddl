(define (problem squeak-991)
  (:domain everyday-agent)
  (:objects chopsticks t-shirt fishing-line packing-tape chalk shoelace butter hinge - physobj
            garage - location
            door-quiet - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at chopsticks garage) (placed-at t-shirt garage) (placed-at fishing-line garage) (placed-at packing-tape garage) (placed-at chalk garage) (placed-at shoelace garage) (placed-at butter garage) (placed-at hinge garage)
    (has-property butter rigid)          ; @stated "The butter is frozen and extremely hard"
  )
  (:goal (achieved door-quiet)))
