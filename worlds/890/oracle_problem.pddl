(define (problem crack-890)
  (:domain everyday-oracle)
  (:objects socks tissue-paper water-bottle notepad straw-hat markers spoon scarf crack - physobj
            sidewalk - location
            hazard-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at sidewalk)
    (placed-at socks sidewalk) (placed-at tissue-paper sidewalk) (placed-at water-bottle sidewalk) (placed-at notepad sidewalk) (placed-at straw-hat sidewalk) (placed-at markers sidewalk) (placed-at spoon sidewalk) (placed-at scarf sidewalk) (placed-at crack sidewalk)
    (has-property socks graspable) (has-property tissue-paper graspable) (has-property water-bottle graspable) (has-property notepad graspable) (has-property straw-hat graspable) (has-property markers graspable) (has-property spoon graspable) (has-property scarf graspable)
    (has-property straw-hat large) (has-property tissue-paper soft) (has-property tissue-paper weak) (has-property notepad thin) (has-property water-bottle container)
    (has-property crack has-gap)         ; @stated "a deep crack in the pavement"
    (in-state markers broken)            ; @stated "The marker's ink is dried out"
    (has-property socks soft)            ; "light in color and not attention-grabbing"
    (marks-hazard straw-hat crack hazard-marked)   ; @hidden
  )
  (:goal (achieved hazard-marked)))
