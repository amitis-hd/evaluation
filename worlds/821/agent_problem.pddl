(define (problem can-821)
  (:domain everyday-agent)
  (:objects bread-knife bottle-cap rock spoon can - physobj
            picnic - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at picnic)
    (placed-at bread-knife picnic) (placed-at bottle-cap picnic) (placed-at rock picnic) (placed-at spoon picnic) (placed-at can picnic)
    (has-property rock large)            ; @stated "a big rock"
    (has-property bread-knife blunt)     ; @stated "The bread knife is very dull and too thick to pierce the metal can"
  )
  (:goal (in-state can opened)))
