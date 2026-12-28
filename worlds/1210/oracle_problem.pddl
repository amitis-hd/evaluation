(define (problem net-1210)
  (:domain everyday-oracle)
  (:objects racket bubble-wrap twist-ties volleyball-net clotheslines fishing-line pool-noodle safety-net - physobj
            yard - location
            net-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at racket yard) (placed-at bubble-wrap yard) (placed-at twist-ties yard) (placed-at volleyball-net yard) (placed-at clotheslines yard) (placed-at fishing-line yard) (placed-at pool-noodle yard) (placed-at safety-net yard)
    (has-property racket graspable) (has-property bubble-wrap graspable) (has-property twist-ties graspable) (has-property volleyball-net graspable) (has-property clotheslines graspable) (has-property fishing-line graspable) (has-property pool-noodle graspable)
    (has-property twist-ties flexible) (has-property clotheslines flexible) (has-property clotheslines long) (has-property fishing-line flexible) (has-property fishing-line thin)
    (has-property fishing-line long) (has-property volleyball-net flexible) (has-property bubble-wrap flexible)
    (in-state safety-net broken)         ; @stated "The safety net on your trampoline has a large hole"
    (has-property volleyball-net porous) ; @stated "The volleyball net squares are larger than the existing safety net"
    (weaves fishing-line volleyball-net) ; @hidden
    (fastens twist-ties) (fastens clotheslines)   ; @hidden
    (net-goal safety-net net-mended)     ; @hidden
  )
  (:goal (achieved net-mended)))
