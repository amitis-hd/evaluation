(define (problem jar-2125)
  (:domain everyday-oracle)
  (:objects stapler elastic-bands paperclips duct-tape shoe spoon jar - physobj
            desk - location
            jar-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at stapler desk) (placed-at elastic-bands desk) (placed-at paperclips desk) (placed-at duct-tape desk) (placed-at shoe desk) (placed-at spoon desk) (placed-at jar desk)
    (has-property stapler graspable) (has-property elastic-bands graspable) (has-property paperclips graspable) (has-property duct-tape graspable) (has-property shoe graspable) (has-property spoon graspable) (has-property jar graspable)
    (has-property jar has-gap) (has-property jar container) (has-property spoon metal) (has-property spoon rigid) (has-property spoon long) (has-property shoe soft)
    (in-state jar broken)                ; @stated "seems to have been sealed shut and doesn't budge"
    (has-property elastic-bands weak)    ; @stated "elastic bands that have unfortunately lost their elasticity"
    (has-property duct-tape weak)        ; @stated "compromised adhesive properties due to high humidity"
    (lever spoon) (open-goal jar jar-open)   ; @hidden
  )
  (:goal (achieved jar-open)))
