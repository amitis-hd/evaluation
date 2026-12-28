(define (problem ring-654)
  (:domain everyday-oracle)
  (:objects magnet shoelace duct-tape notebook hairdryer paintbrush gum twine floor-gap ring - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at magnet bedroom) (placed-at shoelace bedroom) (placed-at duct-tape bedroom) (placed-at notebook bedroom) (placed-at hairdryer bedroom) (placed-at paintbrush bedroom) (placed-at gum bedroom) (placed-at twine bedroom) (placed-at floor-gap bedroom)
    (in-gap ring floor-gap) (out-of-reach ring)   ; "dropped your gold ring in a tiny narrow gap"
    (has-property magnet graspable) (has-property shoelace graspable) (has-property duct-tape graspable) (has-property notebook graspable) (has-property hairdryer graspable) (has-property paintbrush graspable) (has-property gum graspable) (has-property twine graspable) (has-property ring graspable)
    (has-property duct-tape sticky) (has-property shoelace flexible) (has-property twine flexible) (has-property twine long)
    (has-property twine thin) (has-property paintbrush thin) (has-property gum soft) (has-property gum sticky) (has-property ring small)
    (has-property hairdryer electric) (has-property ring metal)
    (has-property magnet magnetic)       ; @stated "a magnet"
    (has-property ring precious)         ; @stated "your gold ring"
    (has-property floor-gap has-gap)     ; @stated "the gap between the boards is really narrow and deep"
    (has-property notebook thin)         ; @stated "a thin notebook"
    (fits-gap twine floor-gap)           ; @hidden
    (fits-gap paintbrush floor-gap)      ; @hidden
    (sticky-when-chewed gum)             ; @hidden
  )
  (:goal (holding ring)))
