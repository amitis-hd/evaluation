(define (problem fire-2040)
  (:domain everyday-oracle)
  (:objects screwdriver chips can-opener water-bottle magnifier newspaper lighter - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at screwdriver camp) (placed-at chips camp) (placed-at can-opener camp) (placed-at water-bottle camp) (placed-at magnifier camp) (placed-at newspaper camp)
    (has-property screwdriver graspable) (has-property chips graspable) (has-property can-opener graspable) (has-property water-bottle graspable) (has-property magnifier graspable) (has-property newspaper graspable)
    (has-property newspaper flexible) (has-property water-bottle container) (has-property chips sealed)
    (in-state lighter broken)            ; @stated "your lighter chooses this time to refuse to spark"
    (in-state magnifier broken)          ; @stated "it has a crack running down its middle"
    (lens magnifier) (tinder newspaper) (fire-goal fire-lit)   ; @hidden
  )
  (:goal (achieved fire-lit)))
