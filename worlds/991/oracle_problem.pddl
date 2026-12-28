(define (problem squeak-991)
  (:domain everyday-oracle)
  (:objects chopsticks t-shirt fishing-line packing-tape chalk shoelace butter hinge - physobj
            garage - location
            door-quiet - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at chopsticks garage) (placed-at t-shirt garage) (placed-at fishing-line garage) (placed-at packing-tape garage) (placed-at chalk garage) (placed-at shoelace garage) (placed-at butter garage) (placed-at hinge garage)
    (has-property chopsticks graspable) (has-property t-shirt graspable) (has-property fishing-line graspable) (has-property packing-tape graspable) (has-property chalk graspable) (has-property shoelace graspable) (has-property butter graspable)
    (has-property t-shirt soft) (has-property t-shirt absorbent) (has-property chalk granular) (has-property packing-tape sticky)
    (has-property fishing-line thin) (has-property hinge metal)
    (has-property butter rigid)          ; @stated "The butter is frozen and extremely hard"
    (lubricant butter)                   ; @hidden
    (applicator t-shirt)                 ; @hidden
    (grease-goal hinge door-quiet)       ; @hidden
  )
  (:goal (achieved door-quiet)))
