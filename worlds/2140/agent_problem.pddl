(define (problem noise-2140)
  (:domain everyday-agent)
  (:objects bottle tin-can radio foil pebbles bell hideout - physobj
            camp - location
            animals-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at bottle camp) (placed-at tin-can camp) (placed-at radio camp) (placed-at foil camp) (placed-at pebbles camp) (placed-at bell camp)
    (placed-at hideout camp)
    (has-property bottle soft)           ; @stated "an empty, soft-plastic water bottle"
    (has-property tin-can sharp)         ; @stated "a tin can with sharp edges"
    (in-state radio broken)              ; @stated "a battery-drained radio"
    (in-state foil folded)               ; @stated "a thin and crumpled sheet of aluminum foil"
    (has-property bell small)            ; @stated "a small bicycle bell"
  )
  (:goal (achieved animals-gone)))
