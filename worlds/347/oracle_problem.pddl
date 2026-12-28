(define (problem screw-347)
  (:domain everyday-oracle)
  (:objects stapler pen magnifying-glass paperclips charger straw cup mouse-pad handbook desk desk-gap screw - physobj
            office - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at stapler office) (placed-at pen office) (placed-at magnifying-glass office) (placed-at paperclips office)
    (placed-at charger office) (placed-at straw office) (placed-at cup office) (placed-at mouse-pad office)
    (placed-at handbook office) (placed-at desk office) (placed-at desk-gap desk)
    (in-gap screw desk-gap) (out-of-reach screw)          ; "rolled under your heavy desk"
    (has-property stapler graspable) (has-property pen graspable) (has-property magnifying-glass graspable)
    (has-property paperclips graspable) (has-property charger graspable) (has-property straw graspable)
    (has-property cup graspable) (has-property mouse-pad graspable) (has-property handbook graspable)
    (has-property screw graspable) (has-property screw small) (has-property screw metal)
    (has-property desk-gap has-gap) (has-property paperclips metal) (has-property paperclips small)
    (has-property pen rigid) (has-property cup container)
    (has-property desk heavy)             ; @stated "your heavy desk which can't be moved"
    (has-property straw flexible)         ; @stated "a flexible, bendy straw"
    (has-property straw short)            ; @stated "not long enough to reach under the desk"
    (long-enough-when-modified paperclips desk-gap)   ; @hidden
  )
  (:goal (holding screw)))
