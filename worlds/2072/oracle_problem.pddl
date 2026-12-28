(define (problem mud-2072)
  (:domain everyday-oracle)
  (:objects water-bottle toy-car blanket basket frisbee map car tire - physobj
            parking-lot - location
            car-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at parking-lot)
    (placed-at water-bottle parking-lot) (placed-at toy-car parking-lot) (placed-at blanket parking-lot) (placed-at basket parking-lot) (placed-at frisbee parking-lot) (placed-at map parking-lot) (placed-at car parking-lot) (placed-at tire parking-lot)
    (has-property water-bottle graspable) (has-property toy-car graspable) (has-property blanket graspable) (has-property basket graspable) (has-property frisbee graspable) (has-property map graspable)
    (has-property tire has-gap) (has-property frisbee rigid) (has-property basket rigid) (has-property map thin)
    (in-state car broken)                ; @stated "your car gets stuck deep in squelchy mud"
    (has-property toy-car small)         ; @stated "your kid's tiny, plastic toy car"
    (has-property blanket weak)          ; @stated "fails to give your car traction due to its thin material"
    (traction-mat frisbee) (traction-mat basket) (drive-goal car tire car-free)   ; @hidden
  )
  (:goal (achieved car-free)))
