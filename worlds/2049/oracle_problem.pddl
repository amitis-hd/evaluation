(define (problem hinges-2049)
  (:domain everyday-oracle)
  (:objects glue rubber-band plastic-knife penny popsicle-stick soap hinge-screw - physobj
            room - location
            door-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at glue room) (placed-at rubber-band room) (placed-at plastic-knife room) (placed-at penny room) (placed-at popsicle-stick room) (placed-at soap room) (placed-at hinge-screw room)
    (has-property glue graspable) (has-property rubber-band graspable) (has-property plastic-knife graspable) (has-property penny graspable) (has-property popsicle-stick graspable) (has-property soap graspable)
    (has-property hinge-screw has-gap) (has-property penny metal) (has-property glue sticky) (has-property rubber-band flexible)
    (in-state hinge-screw broken)        ; @stated "The wooden door to your room doesn't stay closed due to loose brass hinges"
    (has-property plastic-knife weak)    ; @stated "the knife is a plastic one which is incapable of wedging the loose screws tighter"
    (has-property popsicle-stick thin)   ; @stated "a flattened popsicle stick"
    (fits-gap penny hinge-screw) (screw-goal hinge-screw door-fixed)   ; @hidden
  )
  (:goal (achieved door-fixed)))
