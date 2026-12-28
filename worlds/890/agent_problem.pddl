(define (problem crack-890)
  (:domain everyday-agent)
  (:objects socks tissue-paper water-bottle notepad straw-hat markers spoon scarf crack - physobj
            sidewalk - location
            hazard-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at sidewalk)
    (placed-at socks sidewalk) (placed-at tissue-paper sidewalk) (placed-at water-bottle sidewalk) (placed-at notepad sidewalk) (placed-at straw-hat sidewalk) (placed-at markers sidewalk) (placed-at spoon sidewalk) (placed-at scarf sidewalk) (placed-at crack sidewalk)
    (has-property crack has-gap)         ; @stated "a deep crack in the pavement"
    (in-state markers broken)            ; @stated "The marker's ink is dried out"
  )
  (:goal (achieved hazard-marked)))
