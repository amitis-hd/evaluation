(define (problem jar-2125)
  (:domain everyday-agent)
  (:objects stapler elastic-bands paperclips duct-tape shoe spoon jar - physobj
            desk - location
            jar-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at stapler desk) (placed-at elastic-bands desk) (placed-at paperclips desk) (placed-at duct-tape desk) (placed-at shoe desk) (placed-at spoon desk) (placed-at jar desk)
    (in-state jar broken)                ; @stated "seems to have been sealed shut and doesn't budge"
    (has-property elastic-bands weak)    ; @stated "elastic bands that have unfortunately lost their elasticity"
    (has-property duct-tape weak)        ; @stated "compromised adhesive properties due to high humidity"
  )
  (:goal (achieved jar-open)))
