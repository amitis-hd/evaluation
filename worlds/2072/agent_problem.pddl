(define (problem mud-2072)
  (:domain everyday-agent)
  (:objects water-bottle toy-car blanket basket frisbee map car tire - physobj
            parking-lot - location
            car-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at parking-lot)
    (placed-at water-bottle parking-lot) (placed-at toy-car parking-lot) (placed-at blanket parking-lot) (placed-at basket parking-lot) (placed-at frisbee parking-lot) (placed-at map parking-lot) (placed-at car parking-lot) (placed-at tire parking-lot)
    (in-state car broken)                ; @stated "your car gets stuck deep in squelchy mud"
    (has-property toy-car small)         ; @stated "your kid's tiny, plastic toy car"
    (has-property blanket weak)          ; @stated "fails to give your car traction due to its thin material"
  )
  (:goal (achieved car-free)))
