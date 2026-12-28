(define (problem chalk-1992)
  (:domain everyday-agent)
  (:objects eraser rubber-bands stapler scissors tape chalk chalkboard chalk-holder - physobj
            classroom - location
            board-written - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at classroom)
    (placed-at eraser classroom) (placed-at rubber-bands classroom) (placed-at stapler classroom) (placed-at scissors classroom) (placed-at tape classroom) (placed-at chalk classroom) (placed-at chalkboard classroom)
    (in-state chalk-holder broken)       ; @stated "The metal chalk holder in your classroom is jammed"
    (has-property rubber-bands weak)     ; @stated "too small to hold the pale cylindrical chalk or too large that slip off"
  )
  (:goal (achieved board-written)))
