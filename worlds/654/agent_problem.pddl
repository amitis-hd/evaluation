(define (problem ring-654)
  (:domain everyday-agent)
  (:objects magnet shoelace duct-tape notebook hairdryer paintbrush gum twine floor-gap ring - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at magnet bedroom) (placed-at shoelace bedroom) (placed-at duct-tape bedroom) (placed-at notebook bedroom) (placed-at hairdryer bedroom) (placed-at paintbrush bedroom) (placed-at gum bedroom) (placed-at twine bedroom) (placed-at floor-gap bedroom)
    (in-gap ring floor-gap) (out-of-reach ring)   ; "dropped your gold ring in a tiny narrow gap"
    (has-property magnet magnetic)       ; @stated "a magnet"
    (has-property ring precious)         ; @stated "your gold ring"
    (has-property floor-gap has-gap)     ; @stated "the gap between the boards is really narrow and deep"
    (has-property notebook thin)         ; @stated "a thin notebook"
  )
  (:goal (holding ring)))
