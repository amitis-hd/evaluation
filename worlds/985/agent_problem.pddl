(define (problem sawdust-985)
  (:domain everyday-agent)
  (:objects bucket leaf-blower drill masking-tape broom cardboard hose garbage-bag dustpan sawdust - physobj
            garage - location
            sawdust-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at bucket garage) (placed-at leaf-blower garage) (placed-at drill garage) (placed-at masking-tape garage) (placed-at broom garage) (placed-at cardboard garage) (placed-at hose garage) (placed-at garbage-bag garage) (placed-at dustpan garage) (placed-at sawdust garage)
    (has-property sawdust granular)      ; @stated "a pile of sawdust"
    (in-state broom broken)              ; @stated "The broom bristles are worn out"
  )
  (:goal (and (achieved sawdust-gone) (not (in-state sawdust broken)))))
