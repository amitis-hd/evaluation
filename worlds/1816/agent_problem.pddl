(define (problem rudder-1816)
  (:domain everyday-agent)
  (:objects mirror mask flare-gun duct-tape duck broom rudder-socket - physobj
            boat - location
            boat-steered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at mirror boat) (placed-at mask boat) (placed-at flare-gun boat) (placed-at duct-tape boat) (placed-at duck boat) (placed-at broom boat)
    (placed-at rudder-socket boat)
    (in-state rudder-socket broken)      ; @stated "the handle attached to the rudder snaps"
    (has-property duct-tape weak)        ; @stated "Duct tape fails to stick when exposed to water"
    (has-property mask flexible)         ; @stated "the silicone snorkeling mask is flexible and can't hold a fixed position"
    (in-state flare-gun broken)          ; @stated "a signal flare gun without any flares"
    (has-property duck small)            ; @stated "a compact rubber duck"
  )
  (:goal (achieved boat-steered)))
