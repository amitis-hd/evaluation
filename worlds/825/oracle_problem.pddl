(define (problem lemon-825)
  (:domain everyday-oracle)
  (:objects fork plastic-bag water-bottle lemons seafood - physobj
            table - location
            lemon-squeezed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at fork table) (placed-at plastic-bag table) (placed-at water-bottle table) (placed-at lemons table) (placed-at seafood table)
    (has-property fork graspable) (has-property plastic-bag graspable) (has-property water-bottle graspable) (has-property lemons graspable)
    (has-property fork metal) (has-property fork sharp) (has-property plastic-bag flexible) (has-property water-bottle container)
    (has-property lemons soft)
    (has-property fork short)            ; @stated "a fork with short tines"
    (has-property water-bottle small)    ; @stated "a water bottle with a small opening"
    (juices lemons seafood lemon-squeezed)   ; @hidden
  )
  (:goal (achieved lemon-squeezed)))
