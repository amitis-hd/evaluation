(define (problem avocado-2035)
  (:domain everyday-agent)
  (:objects whisk rolling-pin wine-bottle garlic-crusher spoons fork knife avocado - physobj
            kitchen - location
            pit-out - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at whisk kitchen) (placed-at rolling-pin kitchen) (placed-at wine-bottle kitchen) (placed-at garlic-crusher kitchen) (placed-at spoons kitchen) (placed-at fork kitchen) (placed-at knife kitchen) (placed-at avocado kitchen)
    (has-property knife blunt)           ; @stated "your utility knife is blunt"
    (has-property spoons weak)           ; @stated "the only spoon available isn't sufficient for the task"
    (in-state fork broken)               ; @stated "a fork with prongs bent slightly inwards"
  )
  (:goal (achieved pit-out)))
