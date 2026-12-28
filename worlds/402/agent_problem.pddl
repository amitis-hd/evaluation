(define (problem phone-402)
  (:domain everyday-agent)
  (:objects spoons toy-airplane straws binoculars neck-pillow shower-cap bed bed-gap phone - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at spoons bedroom) (placed-at toy-airplane bedroom) (placed-at straws bedroom) (placed-at binoculars bedroom) (placed-at neck-pillow bedroom) (placed-at shower-cap bedroom) (placed-at bed bedroom) (placed-at bed-gap bed)
    (in-gap phone bed-gap) (out-of-reach phone)   ; "stuck under the bed, and it's out of your arm's reach"
    (has-property straws flexible)        ; @stated "bendy straws which effortlessly bend and lose their shape"
  )
  (:goal (holding phone)))
