(define (problem garlic-1691)
  (:domain everyday-agent)
  (:objects bowl spoon fork scissors spatula rolling-pin rock garlic cutting-board - physobj
            kitchen - location
            garlic-minced - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at bowl kitchen) (placed-at spoon kitchen) (placed-at fork kitchen) (placed-at scissors kitchen) (placed-at spatula kitchen) (placed-at rolling-pin kitchen) (placed-at rock kitchen) (placed-at garlic kitchen) (placed-at cutting-board kitchen)
    (has-property rock heavy)            ; @stated "the rock is too heavy and would dent the cutting board"
    (in-state fork broken)               ; @stated "a fork with bent tines"
    (in-state scissors broken)           ; @stated "a rusty pair of scissors"
    (has-property cutting-board fragile) ; @stated "an antique wooden cutting board"
  )
  (:goal (and (achieved garlic-minced) (not (in-state cutting-board broken)) (not (in-state garlic broken)))))
