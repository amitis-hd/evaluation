(define (problem vine-1591)
  (:domain everyday-oracle)
  (:objects watering-can gloves wheel umbrella twine ladder path vine - physobj
            garden - location
            vine-trained - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at watering-can garden) (placed-at gloves garden) (placed-at wheel garden) (placed-at umbrella garden) (placed-at twine garden) (placed-at ladder garden) (placed-at path garden)
    (has-property watering-can graspable) (has-property gloves graspable) (has-property wheel graspable) (has-property umbrella graspable) (has-property twine graspable) (has-property ladder graspable)
    (placed-at vine path) (has-property twine flexible) (has-property watering-can container) (has-property watering-can metal)
    (has-property ladder tall)           ; @stated "a tall fiberglass ladder"
    (has-property twine short)           ; @stated "the twine is too short"
    (in-state wheel broken)              ; @stated "the bicycle wheel is a bit rusty"
    (in-state umbrella broken)           ; @stated "a broken umbrella with a metal skeleton"
    (trellis ladder) (ties twine)        ; @hidden
    (train-site path vine-trained)       ; @hidden
  )
  (:goal (achieved vine-trained)))
