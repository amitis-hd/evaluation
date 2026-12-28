(define (problem transplant-1852)
  (:domain everyday-agent)
  (:objects fork knife paintbrush ladle hammer teaspoon flower ground - physobj
            garden - location
            flower-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at fork garden) (placed-at knife garden) (placed-at paintbrush garden) (placed-at ladle garden) (placed-at hammer garden) (placed-at teaspoon garden) (placed-at flower garden)
    (placed-at ground garden)
    (in-state fork broken)               ; @stated "a fork with only two tines"
    (has-property knife blunt)           ; @stated "a blunt knife"
    (has-property paintbrush thin)       ; @stated "a thin bristled paintbrush"
    (has-property ground rigid)          ; @stated "compressed and hardened by recent rainfall"
    (has-property teaspoon small)        ; @stated "difficult to break with a small tool like a teaspoon"
  )
  (:goal (achieved flower-planted)))
