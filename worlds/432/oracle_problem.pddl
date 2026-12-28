(define (problem trash-432)
  (:domain everyday-oracle)
  (:objects rubber-duck newspaper sandpaper plastic-wrap frisbee paddle goggles lava-lamp ice-tray tweezers sock chopsticks trash - physobj
            garden - location
            trash-collected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at rubber-duck garden) (placed-at newspaper garden) (placed-at sandpaper garden) (placed-at plastic-wrap garden) (placed-at frisbee garden) (placed-at paddle garden) (placed-at goggles garden)
    (placed-at lava-lamp garden) (placed-at ice-tray garden) (placed-at tweezers garden) (placed-at sock garden) (placed-at chopsticks garden) (placed-at trash garden)
    (has-property rubber-duck graspable) (has-property newspaper graspable) (has-property sandpaper graspable) (has-property plastic-wrap graspable) (has-property frisbee graspable) (has-property paddle graspable) (has-property goggles graspable) (has-property lava-lamp graspable) (has-property ice-tray graspable) (has-property tweezers graspable) (has-property sock graspable) (has-property chopsticks graspable) (has-property trash graspable)
    (has-property newspaper flexible) (has-property newspaper thin) (has-property plastic-wrap sticky) (has-property frisbee rigid)
    (has-property frisbee container) (has-property ice-tray container) (has-property ice-tray small) (has-property paddle rigid)
    (has-property sock porous)            ; @stated "an old sock which is filled with holes"
    (has-property chopsticks weak)        ; @stated "chopsticks which are flimsy and easily break"
    (bags-when-folded newspaper trash trash-collected)   ; @hidden
    (bags frisbee trash trash-collected)                 ; @hidden
  )
  (:goal (achieved trash-collected)))
