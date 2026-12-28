(define (problem tags-2097)
  (:domain everyday-agent)
  (:objects paintbrush jar-lid string popsicle-sticks bucket tarp sharpie bed - physobj
            garden - location
            petunias-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at paintbrush garden) (placed-at jar-lid garden) (placed-at string garden) (placed-at popsicle-sticks garden) (placed-at bucket garden) (placed-at tarp garden) (placed-at sharpie garden) (placed-at bed garden)
    (in-state sharpie broken)            ; @stated "a dried-out sharpie that's not writing anymore"
    (has-property string soft)           ; @stated "a roll of soft cotton string"
  )
  (:goal (achieved petunias-marked)))
