(define (problem shelter-2168)
  (:domain everyday-oracle)
  (:objects bottle hat umbrella saw branches tree vines - physobj
            jungle - location
            shelter-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at jungle)
    (placed-at bottle jungle) (placed-at hat jungle) (placed-at umbrella jungle) (placed-at saw jungle) (placed-at branches jungle) (placed-at tree jungle)
    (has-property bottle graspable) (has-property hat graspable) (has-property umbrella graspable) (has-property saw graspable)
    (has-property saw sharp) (has-property saw metal) (has-property branches graspable) (has-property branches rigid) (has-property branches long) (has-property tree supports-weight)
    (has-property vines fragile)         ; @stated "the hanging vines are dried out and brittle"
    (has-property umbrella small)        ; @stated "a small handy umbrella"
    (has-property hat porous)            ; @stated "a wide-brimmed hat made of straw"
    (cutter saw) (lean-to tree shelter-made)   ; @hidden
  )
  (:goal (achieved shelter-made)))
