(define (problem coffee-2141)
  (:domain everyday-agent)
  (:objects saucepan spoon pot elastic-bands sock bandana coffee cup - physobj
            kitchen - location
            coffee-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at saucepan kitchen) (placed-at spoon kitchen) (placed-at pot kitchen) (placed-at elastic-bands kitchen) (placed-at sock kitchen) (placed-at bandana kitchen) (placed-at coffee kitchen) (placed-at cup kitchen)
    (has-property bandana small)         ; @stated "the bandana, being square and small, can only filter a small amount of coffee at a time"
    (has-property pot small)             ; @stated "The cooking pot has a narrow opening"
  )
  (:goal (achieved coffee-made)))
