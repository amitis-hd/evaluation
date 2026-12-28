(define (problem bagholder-1414)
  (:domain everyday-agent)
  (:objects jar duct-tape towel spatula water-bottle novel hula-hoops cord sunglasses trash-bag - physobj
            beach - location
            holder-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at jar beach) (placed-at duct-tape beach) (placed-at towel beach) (placed-at spatula beach) (placed-at water-bottle beach) (placed-at novel beach) (placed-at hula-hoops beach) (placed-at cord beach) (placed-at sunglasses beach) (placed-at trash-bag beach)
    (has-property duct-tape weak)        ; @stated "has lost its stickiness due to humidity"
    (has-property novel fragile)         ; @stated "soaked in saltwater making it brittle"
  )
  (:goal (achieved holder-made)))
