(define (problem fishfood-567)
  (:domain everyday-agent)
  (:objects gloves skewers masking-tape magazine fan mirror marshmallows cabinet cabinet-gap fish-food - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at gloves room) (placed-at skewers room) (placed-at masking-tape room) (placed-at magazine room) (placed-at fan room) (placed-at mirror room) (placed-at marshmallows room) (placed-at cabinet room) (placed-at cabinet-gap cabinet)
    (in-gap fish-food cabinet-gap) (out-of-reach fish-food)   ; "dropped behind a heavy cabinet"
    (has-property cabinet heavy)          ; @stated "a heavy cabinet"
    (has-property cabinet-gap has-gap)    ; @stated "The gap between the cabinet and the wall"
  )
  (:goal (holding fish-food)))
