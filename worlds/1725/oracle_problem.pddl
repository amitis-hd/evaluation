(define (problem rope-1725)
  (:domain everyday-oracle)
  (:objects broomstick stockings rags rocks hose - physobj
            yard - location
            rope-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at broomstick yard) (placed-at stockings yard) (placed-at rags yard) (placed-at rocks yard) (placed-at hose yard)
    (has-property broomstick graspable) (has-property stockings graspable) (has-property rags graspable) (has-property rocks graspable) (has-property hose graspable)
    (has-property broomstick rigid) (has-property broomstick long) (has-property rags flexible) (has-property stockings flexible) (has-property hose flexible)
    (has-property rocks small)
    (has-property stockings short)       ; @stated "a pair of old stockings that barely reach the knees and are really thin"
    (has-property hose short)            ; @stated "a short garden hose"
    (has-property rags absorbent)        ; @stated "semi-soaked rags"
    (joins rags hose rope-made) (joins rags stockings rope-made)   ; @hidden
  )
  (:goal (achieved rope-made)))
