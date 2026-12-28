(define (problem egg-1902)
  (:domain everyday-oracle)
  (:objects spatula grater butter-knife ladle squeezer egg counter - physobj
            kitchen - location
            egg-cracked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at spatula kitchen) (placed-at grater kitchen) (placed-at butter-knife kitchen) (placed-at ladle kitchen) (placed-at squeezer kitchen) (placed-at egg kitchen) (placed-at counter kitchen)
    (has-property spatula graspable) (has-property grater graspable) (has-property butter-knife graspable) (has-property ladle graspable) (has-property squeezer graspable) (has-property egg graspable)
    (has-property egg fragile) (has-property counter rigid)
    (has-property ladle small)           ; @stated "the ladle has a small handle difficult to grip"
    (has-property butter-knife blunt)    ; @stated "the butter knife is very dull and round-edged"
    (has-property grater porous)         ; @stated "the grater has small holes unsuitable for the egg"
    (rap-edge counter) (egg-goal egg egg-cracked)   ; @hidden
  )
  (:goal (achieved egg-cracked)))
