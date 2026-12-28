(define (problem rust-1677)
  (:domain everyday-oracle)
  (:objects wd40 wire-brush coke hammer lime gloves chisel equipment - physobj
            yard - location
            rust-off - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at wd40 yard) (placed-at wire-brush yard) (placed-at coke yard) (placed-at hammer yard) (placed-at lime yard) (placed-at gloves yard) (placed-at chisel yard) (placed-at equipment yard)
    (has-property wd40 graspable) (has-property wire-brush graspable) (has-property coke graspable) (has-property hammer graspable) (has-property lime graspable) (has-property gloves graspable) (has-property chisel graspable)
    (has-property hammer heavy) (has-property wd40 liquid) (has-property coke liquid) (has-property wire-brush metal) (has-property equipment metal)
    (in-state equipment broken)          ; @stated "The rust is heavy and has formed a dense layer of corrosion"
    (in-state wire-brush broken)         ; @stated "a medium-sized wire brush with half of its bristles missing"
    (has-property chisel blunt)          ; @stated "a wide chisel with a blunt edge"
    (has-property coke small)            ; @stated "half a liter of coke"
    (knocks hammer) (penetrant wd40) (scrubs wire-brush)   ; @hidden
    (rust-goal equipment rust-off)       ; @hidden
  )
  (:goal (achieved rust-off)))
