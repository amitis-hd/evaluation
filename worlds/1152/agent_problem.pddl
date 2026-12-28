(define (problem soup-1152)
  (:domain everyday-agent)
  (:objects paper-plate cotton-swab sponge napkin straw serving-spoon fork juice-ice soup - physobj
            table - location
            soup-cool - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at paper-plate table) (placed-at cotton-swab table) (placed-at sponge table) (placed-at napkin table) (placed-at straw table) (placed-at serving-spoon table) (placed-at fork table) (placed-at juice-ice table) (placed-at soup table)
  )
  (:goal (and (achieved soup-cool) (not (in-state soup modified)))))
