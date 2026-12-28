(define (problem leaves-1016)
  (:domain everyday-agent)
  (:objects mop rope mesh bucket scissors floaties duct-tape noodles zip-ties pool leaves - physobj
            backyard - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at mop backyard) (placed-at rope backyard) (placed-at mesh backyard) (placed-at bucket backyard) (placed-at scissors backyard) (placed-at floaties backyard) (placed-at duct-tape backyard) (placed-at noodles backyard) (placed-at zip-ties backyard) (placed-at pool backyard)
    (in-gap leaves pool) (out-of-reach leaves)   ; "filled with leaves"
    (has-property mop short)             ; @stated "the mop handle is too short to reach the entire pool"
  )
  (:goal (not (in-gap leaves pool))))
