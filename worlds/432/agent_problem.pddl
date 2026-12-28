(define (problem trash-432)
  (:domain everyday-agent)
  (:objects rubber-duck newspaper sandpaper plastic-wrap frisbee paddle goggles lava-lamp ice-tray tweezers sock chopsticks trash - physobj
            garden - location
            trash-collected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at rubber-duck garden) (placed-at newspaper garden) (placed-at sandpaper garden) (placed-at plastic-wrap garden) (placed-at frisbee garden) (placed-at paddle garden) (placed-at goggles garden)
    (placed-at lava-lamp garden) (placed-at ice-tray garden) (placed-at tweezers garden) (placed-at sock garden) (placed-at chopsticks garden) (placed-at trash garden)
    (has-property sock porous)            ; @stated "an old sock which is filled with holes"
    (has-property chopsticks weak)        ; @stated "chopsticks which are flimsy and easily break"
  )
  (:goal (achieved trash-collected)))
