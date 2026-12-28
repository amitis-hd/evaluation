(define (problem fence-964)
  (:domain everyday-oracle)
  (:objects twine zip-ties pallet-a pallet-b paint crowbar sledgehammer - physobj
            yard middle - location
            fence-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at twine yard) (placed-at zip-ties yard) (placed-at pallet-a yard) (placed-at pallet-b yard) (placed-at paint yard) (placed-at crowbar yard) (placed-at sledgehammer yard)
    (has-property twine graspable) (has-property zip-ties graspable) (has-property pallet-a graspable) (has-property pallet-b graspable) (has-property paint graspable) (has-property crowbar graspable) (has-property sledgehammer graspable)
    (has-property twine flexible) (has-property twine long) (has-property zip-ties flexible) (has-property zip-ties long) (has-property pallet-a large)
    (has-property pallet-b large) (has-property paint liquid) (has-property crowbar metal)
    (has-property sledgehammer heavy)    ; @stated "The sledgehammer is very heavy to lift"
    (has-property pallet-a weak)         ; @stated "The pallets are fragile and cannot support much weight"
    (has-property pallet-b weak)         ; @stated "The pallets are fragile and cannot support much weight"
    (divide middle)                      ; @hidden
    (fence-pair pallet-a pallet-b fence-up)   ; @hidden
  )
  (:goal (achieved fence-up)))
