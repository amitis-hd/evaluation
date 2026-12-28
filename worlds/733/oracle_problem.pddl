(define (problem polo-733)
  (:domain everyday-oracle)
  (:objects noodles flip-flop-a flip-flop-b lounger - physobj
            pool pool-end - location
            goal-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at noodles pool) (placed-at flip-flop-a pool) (placed-at flip-flop-b pool) (placed-at lounger pool)
    (has-property noodles graspable) (has-property flip-flop-a graspable) (has-property flip-flop-b graspable) (has-property lounger graspable)
    (has-property noodles soft) (has-property noodles flexible) (has-property lounger large) (has-property flip-flop-a small) (has-property flip-flop-b small)
    (has-property noodles short)         ; @stated "the pool noodles are too short"
    (goal-spot pool-end)                 ; @hidden
    (goal-frame lounger goal-made)       ; @hidden
    (marks flip-flop-a flip-flop-b goal-made) (marks flip-flop-b flip-flop-a goal-made)   ; @hidden
  )
  (:goal (achieved goal-made)))
