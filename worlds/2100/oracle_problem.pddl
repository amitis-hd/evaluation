(define (problem greenhouse-2100)
  (:domain everyday-oracle)
  (:objects hose plastic-sheet watering-can sponges cups tray water - physobj
            garden - location
            greenhouse-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hose garden) (placed-at plastic-sheet garden) (placed-at watering-can garden) (placed-at sponges garden) (placed-at cups garden) (placed-at tray garden)
    (has-property hose graspable) (has-property plastic-sheet graspable) (has-property watering-can graspable) (has-property sponges graspable) (has-property cups graspable)
    (inside water watering-can) (has-property water liquid) (has-property watering-can container) (has-property sponges absorbent) (has-property tray rigid) (has-property tray large)
    (has-property plastic-sheet waterproof) (has-property plastic-sheet flexible) (has-property plastic-sheet large)
    (has-property cups porous)           ; @stated "several clear plastic cups (with extra holes)"
    (humidifier sponges) (cover plastic-sheet) (house-goal tray greenhouse-made)   ; @hidden
  )
  (:goal (achieved greenhouse-made)))
