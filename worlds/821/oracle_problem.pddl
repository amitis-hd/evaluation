(define (problem can-821)
  (:domain everyday-oracle)
  (:objects bread-knife bottle-cap rock spoon can - physobj
            picnic - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at picnic)
    (placed-at bread-knife picnic) (placed-at bottle-cap picnic) (placed-at rock picnic) (placed-at spoon picnic) (placed-at can picnic)
    (has-property bread-knife graspable) (has-property bottle-cap graspable) (has-property spoon graspable) (has-property can graspable)
    (has-property can container) (has-property can metal) (has-property bottle-cap small) (has-property bottle-cap metal)
    (has-property spoon metal) (has-property spoon rigid) (has-property rock rigid)
    (has-property rock large)            ; @stated "a big rock"
    (has-property bread-knife blunt)     ; @stated "The bread knife is very dull and too thick to pierce the metal can"
    (grinds rock can)                    ; @hidden
    (pries spoon can)                    ; @hidden
  )
  (:goal (in-state can opened)))
