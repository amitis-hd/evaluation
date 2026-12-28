(define (problem dumbbells-858)
  (:domain everyday-agent)
  (:objects lunchbox bubble-wrap sticky-notes books yoga-mat duct-tape zip-ties dumbbells - physobj
            room - location
            dumbbells-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at lunchbox room) (placed-at bubble-wrap room) (placed-at sticky-notes room) (placed-at books room) (placed-at yoga-mat room) (placed-at duct-tape room) (placed-at zip-ties room) (placed-at dumbbells room)
    (has-property dumbbells heavy)       ; @stated "the dumbbells are too heavy"
    (has-property books weak)            ; @stated "they ruin the form of the books"
    (has-property bubble-wrap weak)      ; @stated "the bubble wrap can't hold them securely"
  )
  (:goal (achieved dumbbells-packed)))
