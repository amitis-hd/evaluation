(define (problem snake-1901)
  (:domain everyday-oracle)
  (:objects squirt-bottle garlic umbrella mothballs whistle broom snake - physobj
            garden - location
            snake-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at squirt-bottle garden) (placed-at garlic garden) (placed-at umbrella garden) (placed-at mothballs garden) (placed-at whistle garden) (placed-at broom garden) (placed-at snake garden)
    (has-property squirt-bottle graspable) (has-property garlic graspable) (has-property umbrella graspable) (has-property mothballs graspable) (has-property whistle graspable) (has-property broom graspable)
    (has-property squirt-bottle container) (has-property broom long)
    (has-property whistle weak)          ; @stated "making the sound of the whistle less effective"
    (has-property garlic weak)           ; @stated "a snake species that is not repelled by the smell of garlic"
    (has-property broom soft)            ; @stated "The broom bristles are soft"
    (in-state umbrella broken)           ; @stated "the umbrella has a torn fabric"
    (sprays squirt-bottle) (shoos broom) (repel-goal snake snake-gone)   ; @hidden
  )
  (:goal (achieved snake-gone)))
