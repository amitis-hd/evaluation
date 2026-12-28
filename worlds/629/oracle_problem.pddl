(define (problem slice-629)
  (:domain everyday-oracle)
  (:objects peeler cream-cheese-container plate cheese-cutter ruler shoehorn pizza-cutter apple - physobj
            kitchen - location
            apple-sliced - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at peeler kitchen) (placed-at cream-cheese-container kitchen) (placed-at plate kitchen) (placed-at cheese-cutter kitchen) (placed-at ruler kitchen) (placed-at shoehorn kitchen) (placed-at pizza-cutter kitchen) (placed-at apple kitchen)
    (has-property peeler graspable) (has-property cream-cheese-container graspable) (has-property plate graspable) (has-property cheese-cutter graspable) (has-property ruler graspable) (has-property shoehorn graspable) (has-property pizza-cutter graspable) (has-property apple graspable)
    (has-property pizza-cutter sharp) (has-property plate stable) (has-property plate rigid) (has-property ruler rigid) (has-property ruler thin)
    (has-property shoehorn rigid) (has-property cream-cheese-container container)
    (has-property peeler blunt)          ; @stated "a blunt vegetable peeler"
    (in-state cheese-cutter broken)      ; @stated "a cheese cutter with a snapped wire"
    (slices-thin pizza-cutter apple apple-sliced)   ; @hidden
  )
  (:goal (achieved apple-sliced)))
