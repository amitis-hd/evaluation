(define (problem screw-347)
  (:domain everyday-agent)
  (:objects stapler pen magnifying-glass paperclips charger straw cup mouse-pad handbook desk desk-gap screw - physobj
            office - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at stapler office) (placed-at pen office) (placed-at magnifying-glass office) (placed-at paperclips office)
    (placed-at charger office) (placed-at straw office) (placed-at cup office) (placed-at mouse-pad office)
    (placed-at handbook office) (placed-at desk office) (placed-at desk-gap desk)
    (in-gap screw desk-gap) (out-of-reach screw)          ; "rolled under your heavy desk"
    (has-property desk heavy)             ; @stated "your heavy desk which can't be moved"
    (has-property straw flexible)         ; @stated "a flexible, bendy straw"
    (has-property straw short)            ; @stated "not long enough to reach under the desk"
  )
  (:goal (holding screw)))
