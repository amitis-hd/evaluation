(define (problem net-1210)
  (:domain everyday-agent)
  (:objects racket bubble-wrap twist-ties volleyball-net clotheslines fishing-line pool-noodle safety-net - physobj
            yard - location
            net-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at racket yard) (placed-at bubble-wrap yard) (placed-at twist-ties yard) (placed-at volleyball-net yard) (placed-at clotheslines yard) (placed-at fishing-line yard) (placed-at pool-noodle yard) (placed-at safety-net yard)
    (in-state safety-net broken)         ; @stated "The safety net on your trampoline has a large hole"
    (has-property volleyball-net porous) ; @stated "The volleyball net squares are larger than the existing safety net"
  )
  (:goal (achieved net-mended)))
