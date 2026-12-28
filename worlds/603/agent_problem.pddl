(define (problem hide-603)
  (:domain everyday-agent)
  (:objects shoebox dvd-case duct-tape bookshelf pillow valuables - physobj
            room - location
            valuables-hidden - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at shoebox room) (placed-at dvd-case room) (placed-at duct-tape room) (placed-at bookshelf room) (placed-at pillow room) (placed-at valuables room)
    (has-property valuables precious)    ; @stated "valuable items"
    (has-property dvd-case thin)         ; @stated "an empty DVD case"
  )
  (:goal (achieved valuables-hidden)))
