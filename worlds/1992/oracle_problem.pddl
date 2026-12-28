(define (problem chalk-1992)
  (:domain everyday-oracle)
  (:objects eraser rubber-bands stapler scissors tape chalk chalkboard chalk-holder - physobj
            classroom - location
            board-written - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at classroom)
    (placed-at eraser classroom) (placed-at rubber-bands classroom) (placed-at stapler classroom) (placed-at scissors classroom) (placed-at tape classroom) (placed-at chalk classroom) (placed-at chalkboard classroom)
    (has-property eraser graspable) (has-property rubber-bands graspable) (has-property stapler graspable) (has-property scissors graspable) (has-property tape graspable) (has-property chalk graspable)
    (has-property tape sticky) (has-property scissors sharp) (has-property chalk fragile)
    (in-state chalk-holder broken)       ; @stated "The metal chalk holder in your classroom is jammed"
    (has-property rubber-bands weak)     ; @stated "too small to hold the pale cylindrical chalk or too large that slip off"
    (sleeve tape) (chalk-of chalk) (write-goal chalkboard board-written)   ; @hidden
  )
  (:goal (achieved board-written)))
