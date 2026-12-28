(define (problem rope-1725)
  (:domain everyday-agent)
  (:objects broomstick stockings rags rocks hose - physobj
            yard - location
            rope-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at broomstick yard) (placed-at stockings yard) (placed-at rags yard) (placed-at rocks yard) (placed-at hose yard)
    (has-property stockings short)       ; @stated "a pair of old stockings that barely reach the knees and are really thin"
    (has-property hose short)            ; @stated "a short garden hose"
    (has-property rags absorbent)        ; @stated "semi-soaked rags"
  )
  (:goal (achieved rope-made)))
