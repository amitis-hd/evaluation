(define (problem rudder-1816)
  (:domain everyday-oracle)
  (:objects mirror mask flare-gun duct-tape duck broom rudder-socket - physobj
            boat - location
            boat-steered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at mirror boat) (placed-at mask boat) (placed-at flare-gun boat) (placed-at duct-tape boat) (placed-at duck boat) (placed-at broom boat)
    (has-property mirror graspable) (has-property mask graspable) (has-property flare-gun graspable) (has-property duct-tape graspable) (has-property duck graspable) (has-property broom graspable)
    (placed-at rudder-socket boat) (has-property rudder-socket has-gap) (has-property broom rigid)
    (in-state rudder-socket broken)      ; @stated "the handle attached to the rudder snaps"
    (has-property duct-tape weak)        ; @stated "Duct tape fails to stick when exposed to water"
    (has-property mask flexible)         ; @stated "the silicone snorkeling mask is flexible and can't hold a fixed position"
    (in-state flare-gun broken)          ; @stated "a signal flare gun without any flares"
    (has-property duck small)            ; @stated "a compact rubber duck"
    (tiller broom) (steer-goal rudder-socket boat-steered)   ; @hidden
  )
  (:goal (achieved boat-steered)))
