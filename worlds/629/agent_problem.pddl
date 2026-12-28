(define (problem slice-629)
  (:domain everyday-agent)
  (:objects peeler cream-cheese-container plate cheese-cutter ruler shoehorn pizza-cutter apple - physobj
            kitchen - location
            apple-sliced - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at peeler kitchen) (placed-at cream-cheese-container kitchen) (placed-at plate kitchen) (placed-at cheese-cutter kitchen) (placed-at ruler kitchen) (placed-at shoehorn kitchen) (placed-at pizza-cutter kitchen) (placed-at apple kitchen)
    (has-property peeler blunt)          ; @stated "a blunt vegetable peeler"
    (in-state cheese-cutter broken)      ; @stated "a cheese cutter with a snapped wire"
  )
  (:goal (achieved apple-sliced)))
