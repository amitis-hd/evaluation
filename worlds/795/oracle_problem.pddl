(define (problem pool-795)
  (:domain everyday-oracle)
  (:objects mop dustpan brush fishing-net tongs deep-end debris - physobj
            pool - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at mop pool) (placed-at dustpan pool) (placed-at brush pool) (placed-at fishing-net pool) (placed-at tongs pool) (placed-at deep-end pool)
    (in-gap debris deep-end) (out-of-reach debris)   ; "clean the pool floor", including "the deep end of the pool"
    (has-property mop graspable) (has-property dustpan graspable) (has-property brush graspable) (has-property fishing-net graspable) (has-property tongs graspable)
    (has-property fishing-net porous) (has-property dustpan container) (has-property brush rigid) (has-property tongs metal)
    (has-property deep-end has-gap) (has-property debris small)
    (has-property mop short)             ; @stated "the mop's handle is too short to reach the deep end"
    (long-enough-when-modified fishing-net deep-end)   ; @hidden
    (catches fishing-net)                ; @hidden
  )
  (:goal (not (in-gap debris deep-end))))
