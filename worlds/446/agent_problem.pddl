(define (problem butter-446)
  (:domain everyday-agent)
  (:objects ice-block grater scale hot-water-bottle glass butter - physobj
            kitchen - location
            butter-soft - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ice-block kitchen) (placed-at grater kitchen) (placed-at scale kitchen) (placed-at hot-water-bottle kitchen) (placed-at glass kitchen) (placed-at butter kitchen)
    (in-state grater used)                ; @stated "the cheese grater is already in use"
    (has-property butter rigid)           ; @stated "the butter is frozen solid"
  )
  (:goal (achieved butter-soft)))
