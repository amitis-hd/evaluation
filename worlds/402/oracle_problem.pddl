(define (problem phone-402)
  (:domain everyday-oracle)
  (:objects spoons toy-airplane straws binoculars neck-pillow shower-cap bed bed-gap phone - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at spoons bedroom) (placed-at toy-airplane bedroom) (placed-at straws bedroom) (placed-at binoculars bedroom) (placed-at neck-pillow bedroom) (placed-at shower-cap bedroom) (placed-at bed bedroom) (placed-at bed-gap bed)
    (in-gap phone bed-gap) (out-of-reach phone)   ; "stuck under the bed, and it's out of your arm's reach"
    (has-property spoons graspable) (has-property toy-airplane graspable) (has-property straws graspable) (has-property binoculars graspable) (has-property neck-pillow graspable) (has-property shower-cap graspable) (has-property phone graspable)
    (has-property bed-gap has-gap) (has-property bed heavy) (has-property spoons metal) (has-property spoons small)
    (has-property toy-airplane small) (has-property binoculars rigid) (has-property neck-pillow soft) (has-property shower-cap flexible)
    (has-property straws flexible)        ; @stated "bendy straws which effortlessly bend and lose their shape"
  )
  (:goal (holding phone)))
