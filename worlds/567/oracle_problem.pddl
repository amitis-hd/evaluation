(define (problem fishfood-567)
  (:domain everyday-oracle)
  (:objects gloves skewers masking-tape magazine fan mirror marshmallows cabinet cabinet-gap fish-food - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at gloves room) (placed-at skewers room) (placed-at masking-tape room) (placed-at magazine room) (placed-at fan room) (placed-at mirror room) (placed-at marshmallows room) (placed-at cabinet room) (placed-at cabinet-gap cabinet)
    (in-gap fish-food cabinet-gap) (out-of-reach fish-food)   ; "dropped behind a heavy cabinet"
    (has-property gloves graspable) (has-property skewers graspable) (has-property masking-tape graspable) (has-property magazine graspable) (has-property fan graspable) (has-property marshmallows graspable) (has-property fish-food graspable)
    (has-property masking-tape sticky) (has-property magazine thin) (has-property magazine flexible) (has-property skewers long)
    (has-property skewers thin) (has-property mirror fragile) (has-property marshmallows soft) (has-property gloves flexible)
    (has-property cabinet heavy)          ; @stated "a heavy cabinet"
    (has-property cabinet-gap has-gap)    ; @stated "The gap between the cabinet and the wall"
    (fits-gap magazine cabinet-gap)       ; @hidden
  )
  (:goal (holding fish-food)))
