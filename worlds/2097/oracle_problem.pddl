(define (problem tags-2097)
  (:domain everyday-oracle)
  (:objects paintbrush jar-lid string popsicle-sticks bucket tarp sharpie bed - physobj
            garden - location
            petunias-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at paintbrush garden) (placed-at jar-lid garden) (placed-at string garden) (placed-at popsicle-sticks garden) (placed-at bucket garden) (placed-at tarp garden) (placed-at sharpie garden) (placed-at bed garden)
    (has-property paintbrush graspable) (has-property jar-lid graspable) (has-property string graspable) (has-property popsicle-sticks graspable) (has-property bucket graspable) (has-property tarp graspable) (has-property sharpie graspable)
    (has-property bed has-gap) (has-property bed soft) (has-property string flexible) (has-property jar-lid metal) (has-property popsicle-sticks rigid)
    (in-state sharpie broken)            ; @stated "a dried-out sharpie that's not writing anymore"
    (has-property string soft)           ; @stated "a roll of soft cotton string"
    (flag string) (stake popsicle-sticks) (mark-goal bed petunias-marked)   ; @hidden
  )
  (:goal (achieved petunias-marked)))
