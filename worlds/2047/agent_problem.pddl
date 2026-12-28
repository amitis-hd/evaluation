(define (problem key-2047)
  (:domain everyday-agent)
  (:objects pencil spoon tealight hairdryer nail-file tweezers lock key - physobj
            door - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at door)
    (placed-at pencil door) (placed-at spoon door) (placed-at tealight door) (placed-at hairdryer door) (placed-at nail-file door) (placed-at tweezers door) (placed-at lock door)
    (placed-at key lock) (part-of key lock)
    (in-state key broken)                ; @stated "A small, slightly rusted key is stuck in an old iron door lock"
    (has-property spoon fragile)         ; @stated "a fragile white plastic spoon"
    (has-property tweezers blunt)        ; @stated "the tweezers are blunt-ended and lack the necessary grip"
    (has-property hairdryer weak)        ; @stated "not potent enough to heat and expand the lock"
  )
  (:goal (not (part-of key lock))))
