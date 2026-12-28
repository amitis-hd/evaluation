(define (problem noise-2140)
  (:domain everyday-oracle)
  (:objects bottle tin-can radio foil pebbles bell hideout - physobj
            camp - location
            animals-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at bottle camp) (placed-at tin-can camp) (placed-at radio camp) (placed-at foil camp) (placed-at pebbles camp) (placed-at bell camp)
    (has-property bottle graspable) (has-property tin-can graspable) (has-property radio graspable) (has-property foil graspable) (has-property pebbles graspable) (has-property bell graspable)
    (placed-at hideout camp) (has-property bell metal) (has-property pebbles small)
    (has-property bottle soft)           ; @stated "an empty, soft-plastic water bottle"
    (has-property tin-can sharp)         ; @stated "a tin can with sharp edges"
    (in-state radio broken)              ; @stated "a battery-drained radio"
    (in-state foil folded)               ; @stated "a thin and crumpled sheet of aluminum foil"
    (has-property bell small)            ; @stated "a small bicycle bell"
    (ringer bell) (cover-site hideout animals-gone)   ; @hidden
  )
  (:goal (achieved animals-gone)))
