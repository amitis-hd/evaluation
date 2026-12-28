(define (problem dumbbells-858)
  (:domain everyday-oracle)
  (:objects lunchbox bubble-wrap sticky-notes books yoga-mat duct-tape zip-ties dumbbells - physobj
            room - location
            dumbbells-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at lunchbox room) (placed-at bubble-wrap room) (placed-at sticky-notes room) (placed-at books room) (placed-at yoga-mat room) (placed-at duct-tape room) (placed-at zip-ties room) (placed-at dumbbells room)
    (has-property lunchbox graspable) (has-property bubble-wrap graspable) (has-property sticky-notes graspable) (has-property books graspable) (has-property yoga-mat graspable) (has-property duct-tape graspable) (has-property zip-ties graspable) (has-property dumbbells graspable)
    (has-property yoga-mat flexible) (has-property yoga-mat soft) (has-property yoga-mat long) (has-property duct-tape sticky)
    (has-property zip-ties flexible) (has-property lunchbox container) (has-property lunchbox small) (has-property bubble-wrap soft)
    (has-property dumbbells heavy)       ; @stated "the dumbbells are too heavy"
    (has-property books weak)            ; @stated "they ruin the form of the books"
    (has-property bubble-wrap weak)      ; @stated "the bubble wrap can't hold them securely"
    (cushion-roll yoga-mat dumbbells)    ; @hidden
    (binds duct-tape) (binds zip-ties)   ; @hidden
    (pack-goal dumbbells dumbbells-packed)   ; @hidden
  )
  (:goal (achieved dumbbells-packed)))
