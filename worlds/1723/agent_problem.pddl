(define (problem wallball-1723)
  (:domain everyday-agent)
  (:objects foam-ball duct-tape tennis-balls fabric-bag sand bottles soccer-ball - physobj
            gym - location
            ball-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at gym)
    (placed-at foam-ball gym) (placed-at duct-tape gym) (placed-at tennis-balls gym) (placed-at fabric-bag gym) (placed-at sand gym) (placed-at bottles gym) (placed-at soccer-ball gym)
    (in-state soccer-ball broken)        ; @stated "The soccer ball has a hole in it, so it cannot maintain its shape"
    (has-property duct-tape weak)        ; @stated "The duct tape is flimsy"
  )
  (:goal (achieved ball-made)))
