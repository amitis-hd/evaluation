(define (problem greenhouse-2100)
  (:domain everyday-agent)
  (:objects hose plastic-sheet watering-can sponges cups tray water - physobj
            garden - location
            greenhouse-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hose garden) (placed-at plastic-sheet garden) (placed-at watering-can garden) (placed-at sponges garden) (placed-at cups garden) (placed-at tray garden)
    (inside water watering-can)
    (has-property cups porous)           ; @stated "several clear plastic cups (with extra holes)"
  )
  (:goal (achieved greenhouse-made)))
