(define (problem trash-2078)
  (:domain everyday-agent)
  (:objects toy-car twine novel radio blanket trash - physobj
            park home - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at toy-car park) (placed-at twine park) (placed-at novel park) (placed-at radio park) (placed-at blanket park) (placed-at trash park)
    (has-property twine rigid)           ; @stated "a ball of robust twine"
    (has-property blanket weak)          ; @stated "thin nylon material which can't support the trash's weight"
  )
  (:goal (placed-at trash home)))
