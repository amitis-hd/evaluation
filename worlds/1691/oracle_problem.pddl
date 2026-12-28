(define (problem garlic-1691)
  (:domain everyday-oracle)
  (:objects bowl spoon fork scissors spatula rolling-pin rock garlic cutting-board - physobj
            kitchen - location
            garlic-minced - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at bowl kitchen) (placed-at spoon kitchen) (placed-at fork kitchen) (placed-at scissors kitchen) (placed-at spatula kitchen) (placed-at rolling-pin kitchen) (placed-at rock kitchen) (placed-at garlic kitchen) (placed-at cutting-board kitchen)
    (has-property bowl graspable) (has-property spoon graspable) (has-property fork graspable) (has-property scissors graspable) (has-property spatula graspable) (has-property rolling-pin graspable) (has-property rock graspable) (has-property garlic graspable)
    (has-property rolling-pin rigid) (has-property spoon rigid) (has-property bowl container) (has-property bowl rigid) (has-property garlic small) (has-property spatula soft)
    (has-property rock heavy)            ; @stated "the rock is too heavy and would dent the cutting board"
    (in-state fork broken)               ; @stated "a fork with bent tines"
    (in-state scissors broken)           ; @stated "a rusty pair of scissors"
    (has-property cutting-board fragile) ; @stated "an antique wooden cutting board"
    (crusher rolling-pin) (crusher spoon) (surface cutting-board) (surface bowl)   ; @hidden
    (garlic-goal garlic garlic-minced)   ; @hidden
  )
  (:goal (and (achieved garlic-minced) (not (in-state cutting-board broken)) (not (in-state garlic broken)))))
