(define (problem vent-1615)
  (:domain everyday-oracle)
  (:objects tape-measure putty mirror selfie-stick candy flashlight vent item - physobj
            sidewalk - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at sidewalk)
    (placed-at tape-measure sidewalk) (placed-at putty sidewalk) (placed-at mirror sidewalk) (placed-at selfie-stick sidewalk) (placed-at candy sidewalk) (placed-at flashlight sidewalk) (placed-at vent sidewalk)
    (has-property tape-measure graspable) (has-property putty graspable) (has-property mirror graspable) (has-property selfie-stick graspable) (has-property candy graspable) (has-property flashlight graspable)
    (in-gap item vent) (out-of-reach item)   ; "lost item in an unreachable narrow vent"
    (has-property item graspable) (has-property item small) (has-property vent has-gap) (has-property tape-measure long) (has-property tape-measure metal)
    (has-property tape-measure hook-shaped)
    (has-property item liquid)           ; @stated "a valuable small, slimy lost item"
    (has-property putty weak)            ; @stated "a sticky putty that loses its stickiness fast"
    (has-property selfie-stick short)    ; @stated "a selfie stick which only extends up to 6 inches"
    (in-state flashlight broken)         ; @stated "a non-functional flashlight"
    (in-state mirror broken)             ; @stated "a small facial mirror with a broken handle"
  )
  (:goal (holding item)))
