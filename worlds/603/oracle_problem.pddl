(define (problem hide-603)
  (:domain everyday-oracle)
  (:objects shoebox dvd-case duct-tape bookshelf pillow valuables - physobj
            room - location
            valuables-hidden - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at shoebox room) (placed-at dvd-case room) (placed-at duct-tape room) (placed-at bookshelf room) (placed-at pillow room) (placed-at valuables room)
    (has-property shoebox graspable) (has-property dvd-case graspable) (has-property duct-tape graspable) (has-property pillow graspable) (has-property valuables graspable)
    (has-property shoebox container) (has-property dvd-case container) (has-property dvd-case openable) (has-property duct-tape sticky)
    (has-property pillow soft) (has-property bookshelf supports-weight) (has-property valuables small)
    (has-property valuables precious)    ; @stated "valuable items"
    (has-property dvd-case thin)         ; @stated "an empty DVD case"
    (disguises dvd-case bookshelf valuables-hidden)    ; @hidden
    (conceals shoebox bookshelf valuables-hidden)      ; @hidden
  )
  (:goal (achieved valuables-hidden)))
