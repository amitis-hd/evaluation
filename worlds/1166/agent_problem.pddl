(define (problem leg-1166)
  (:domain everyday-agent)
  (:objects yarn butter-knife gum book twine mop cooking-oil table table-leg socket - physobj
            kitchen - location
            leg-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at yarn kitchen) (placed-at butter-knife kitchen) (placed-at gum kitchen) (placed-at book kitchen) (placed-at twine kitchen) (placed-at mop kitchen) (placed-at cooking-oil kitchen) (placed-at table kitchen)
    (placed-at table-leg table) (part-of table-leg table)  (placed-at socket table)
    (in-state table-leg broken)          ; @stated "One of the legs of your kitchen table is loose"
    (has-property gum weak)              ; @stated "chewing gum that ... doesn't get sticky enough"
  )
  (:goal (achieved leg-fixed)))
