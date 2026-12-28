(define (problem hammock-1205)
  (:domain everyday-oracle)
  (:objects wire toothpick staple-gun duct-tape scissors t-shirt tear - physobj
            garden - location
            tear-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at wire garden) (placed-at toothpick garden) (placed-at staple-gun garden) (placed-at duct-tape garden) (placed-at scissors garden) (placed-at t-shirt garden) (placed-at tear garden)
    (has-property wire graspable) (has-property toothpick graspable) (has-property staple-gun graspable) (has-property duct-tape graspable) (has-property scissors graspable) (has-property t-shirt graspable)
    (has-property wire flexible) (has-property wire metal) (has-property wire thin) (has-property scissors sharp) (has-property duct-tape sticky)
    (has-property t-shirt flexible)
    (in-state tear broken)               ; @stated "Your outdoor hammock has a small tear in it"
    (has-property tear flexible)         ; @stated "the hammock fabric is very elastic"
    (laces wire tear tear-mended)        ; @hidden
    (staples staple-gun t-shirt tear tear-mended)   ; @hidden
  )
  (:goal (achieved tear-mended)))
