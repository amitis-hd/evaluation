(define (problem trash-2078)
  (:domain everyday-oracle)
  (:objects toy-car twine novel radio blanket trash - physobj
            park home - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at toy-car park) (placed-at twine park) (placed-at novel park) (placed-at radio park) (placed-at blanket park) (placed-at trash park)
    (has-property toy-car graspable) (has-property twine graspable) (has-property novel graspable) (has-property radio graspable) (has-property blanket graspable) (has-property trash graspable)
    (has-property twine flexible) (has-property twine long) (has-property toy-car small)
    (has-property twine rigid)           ; @stated "a ball of robust twine"
    (has-property blanket weak)          ; @stated "thin nylon material which can't support the trash's weight"
    (loose-trash trash) (bundler twine)  ; @hidden
  )
  (:goal (placed-at trash home)))
