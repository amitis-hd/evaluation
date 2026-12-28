(define (problem bagholder-1414)
  (:domain everyday-oracle)
  (:objects jar duct-tape towel spatula water-bottle novel hula-hoops cord sunglasses trash-bag - physobj
            beach - location
            holder-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at jar beach) (placed-at duct-tape beach) (placed-at towel beach) (placed-at spatula beach) (placed-at water-bottle beach) (placed-at novel beach) (placed-at hula-hoops beach) (placed-at cord beach) (placed-at sunglasses beach) (placed-at trash-bag beach)
    (has-property jar graspable) (has-property duct-tape graspable) (has-property towel graspable) (has-property spatula graspable) (has-property water-bottle graspable) (has-property novel graspable) (has-property hula-hoops graspable) (has-property cord graspable) (has-property sunglasses graspable) (has-property trash-bag graspable)
    (has-property jar fragile) (has-property jar container) (has-property water-bottle container) (has-property cord flexible) (has-property trash-bag flexible)
    (has-property trash-bag container) (has-property hula-hoops rigid)
    (has-property duct-tape weak)        ; @stated "has lost its stickiness due to humidity"
    (has-property novel fragile)         ; @stated "soaked in saltwater making it brittle"
    (holds-open trash-bag hula-hoops holder-made)   ; @hidden
  )
  (:goal (achieved holder-made)))
