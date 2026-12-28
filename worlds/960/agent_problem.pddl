(define (problem hay-960)
  (:domain everyday-agent)
  (:objects hockey-stick rope shovel litter-box tarp screws hay-bale - physobj
            field barn - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at field)
    (placed-at hockey-stick field) (placed-at rope field) (placed-at shovel field) (placed-at litter-box field) (placed-at tarp field) (placed-at screws field) (placed-at hay-bale field)
    (in-state hockey-stick broken)       ; @stated "the hockey stick is cracked lengthwise"
    (in-state tarp broken)               ; @stated "the tarp has many tears and holes"
    (has-property rope short)            ; @stated "a short length of rope"
    (has-property rope weak)             ; @stated "the rope is too weak to support the bale"
  )
  (:goal (placed-at hay-bale barn)))
