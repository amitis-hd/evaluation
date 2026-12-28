(define (problem polo-733)
  (:domain everyday-agent)
  (:objects noodles flip-flop-a flip-flop-b lounger - physobj
            pool pool-end - location
            goal-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at noodles pool) (placed-at flip-flop-a pool) (placed-at flip-flop-b pool) (placed-at lounger pool)
    (has-property noodles short)         ; @stated "the pool noodles are too short"
  )
  (:goal (achieved goal-made)))
