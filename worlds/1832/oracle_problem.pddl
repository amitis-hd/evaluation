(define (problem snowball-1832)
  (:domain everyday-oracle)
  (:objects towel scoop bag rake bucket spray-bottle snow - physobj
            yard - location
            snowball-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at towel yard) (placed-at scoop yard) (placed-at bag yard) (placed-at rake yard) (placed-at bucket yard) (placed-at spray-bottle yard) (placed-at snow yard)
    (has-property towel graspable) (has-property scoop graspable) (has-property bag graspable) (has-property rake graspable) (has-property bucket graspable) (has-property spray-bottle graspable)
    (has-property towel absorbent) (has-property bucket container) (has-property rake heavy)
    (has-property snow granular)         ; @stated "the snow texture is disappointingly dry and powdery"
    (has-property towel liquid)          ; @stated "a large, already damp towel"
    (in-state scoop broken)              ; @stated "a slightly rusty ice cream scoop"
    (in-state bag broken)                ; @stated "a large perforated plastic bag"
    (in-state spray-bottle broken)       ; @stated "an empty spray bottle with a failing nozzle"
    (wrings towel) (ball-goal snow snowball-made)   ; @hidden
  )
  (:goal (achieved snowball-made)))
