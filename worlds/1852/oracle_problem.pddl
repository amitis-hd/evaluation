(define (problem transplant-1852)
  (:domain everyday-oracle)
  (:objects fork knife paintbrush ladle hammer teaspoon flower ground - physobj
            garden - location
            flower-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at fork garden) (placed-at knife garden) (placed-at paintbrush garden) (placed-at ladle garden) (placed-at hammer garden) (placed-at teaspoon garden) (placed-at flower garden)
    (has-property fork graspable) (has-property knife graspable) (has-property paintbrush graspable) (has-property ladle graspable) (has-property hammer graspable) (has-property teaspoon graspable) (has-property flower graspable)
    (placed-at ground garden) (has-property fork metal) (has-property ladle container) (has-property flower fragile)
    (in-state fork broken)               ; @stated "a fork with only two tines"
    (has-property knife blunt)           ; @stated "a blunt knife"
    (has-property paintbrush thin)       ; @stated "a thin bristled paintbrush"
    (has-property ground rigid)          ; @stated "compressed and hardened by recent rainfall"
    (has-property teaspoon small)        ; @stated "difficult to break with a small tool like a teaspoon"
    (loosens fork) (loosens knife) (scoops ladle) (plant-goal ground flower-planted)   ; @hidden
  )
  (:goal (achieved flower-planted)))
