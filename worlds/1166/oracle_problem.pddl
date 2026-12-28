(define (problem leg-1166)
  (:domain everyday-oracle)
  (:objects yarn butter-knife gum book twine mop cooking-oil table table-leg socket - physobj
            kitchen - location
            leg-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at yarn kitchen) (placed-at butter-knife kitchen) (placed-at gum kitchen) (placed-at book kitchen) (placed-at twine kitchen) (placed-at mop kitchen) (placed-at cooking-oil kitchen) (placed-at table kitchen)
    (has-property yarn graspable) (has-property butter-knife graspable) (has-property gum graspable) (has-property book graspable) (has-property twine graspable) (has-property mop graspable) (has-property cooking-oil graspable)
    (placed-at table-leg table) (part-of table-leg table) (has-property table-leg graspable) (placed-at socket table)
    (has-property socket has-gap) (has-property twine flexible) (has-property yarn flexible) (has-property book heavy) (has-property cooking-oil liquid)
    (in-state table-leg broken)          ; @stated "One of the legs of your kitchen table is loose"
    (has-property gum weak)              ; @stated "chewing gum that ... doesn't get sticky enough"
    (packs twine) (packs yarn)           ; @hidden
    (fits-socket table-leg socket leg-fixed)   ; @hidden
  )
  (:goal (achieved leg-fixed)))
