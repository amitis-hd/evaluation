(define (problem wallball-1723)
  (:domain everyday-oracle)
  (:objects foam-ball duct-tape tennis-balls fabric-bag sand bottles soccer-ball - physobj
            gym - location
            ball-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at gym)
    (placed-at foam-ball gym) (placed-at duct-tape gym) (placed-at tennis-balls gym) (placed-at fabric-bag gym) (placed-at sand gym) (placed-at bottles gym) (placed-at soccer-ball gym)
    (has-property foam-ball graspable) (has-property duct-tape graspable) (has-property tennis-balls graspable) (has-property fabric-bag graspable) (has-property sand graspable) (has-property bottles graspable)
    (has-property soccer-ball has-gap) (has-property sand granular) (has-property fabric-bag container) (has-property fabric-bag thin) (has-property tennis-balls rigid)
    (has-property tennis-balls small) (has-property foam-ball soft)
    (in-state soccer-ball broken)        ; @stated "The soccer ball has a hole in it, so it cannot maintain its shape"
    (has-property duct-tape weak)        ; @stated "The duct tape is flimsy"
    (filler sand) (core fabric-bag) (packing tennis-balls)   ; @hidden
    (ball-goal soccer-ball ball-made)    ; @hidden
  )
  (:goal (achieved ball-made)))
