(define (problem hay-960)
  (:domain everyday-oracle)
  (:objects hockey-stick rope shovel litter-box tarp screws hay-bale - physobj
            field barn - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at field)
    (placed-at hockey-stick field) (placed-at rope field) (placed-at shovel field) (placed-at litter-box field) (placed-at tarp field) (placed-at screws field) (placed-at hay-bale field)
    (has-property hockey-stick graspable) (has-property rope graspable) (has-property shovel graspable) (has-property litter-box graspable) (has-property tarp graspable) (has-property screws graspable)
    (has-property tarp large) (has-property tarp flexible) (has-property rope flexible) (has-property litter-box container)
    (has-property litter-box small) (has-property shovel rigid) (has-property hay-bale heavy) (has-property hay-bale large)
    (in-state hockey-stick broken)       ; @stated "the hockey stick is cracked lengthwise"
    (in-state tarp broken)               ; @stated "the tarp has many tears and holes"
    (has-property rope short)            ; @stated "a short length of rope"
    (has-property rope weak)             ; @stated "the rope is too weak to support the bale"
    (drags tarp hay-bale)                ; @hidden
  )
  (:goal (placed-at hay-bale barn)))
