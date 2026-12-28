(define (problem leaves-1016)
  (:domain everyday-oracle)
  (:objects mop rope mesh bucket scissors floaties duct-tape noodles zip-ties pool leaves - physobj
            backyard - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at mop backyard) (placed-at rope backyard) (placed-at mesh backyard) (placed-at bucket backyard) (placed-at scissors backyard) (placed-at floaties backyard) (placed-at duct-tape backyard) (placed-at noodles backyard) (placed-at zip-ties backyard) (placed-at pool backyard)
    (has-property mop graspable) (has-property rope graspable) (has-property mesh graspable) (has-property bucket graspable) (has-property scissors graspable) (has-property floaties graspable) (has-property duct-tape graspable) (has-property noodles graspable) (has-property zip-ties graspable)
    (in-gap leaves pool) (out-of-reach leaves)   ; "filled with leaves"
    (has-property pool has-gap) (has-property rope long) (has-property rope flexible) (has-property mesh porous) (has-property mesh flexible)
    (has-property zip-ties flexible) (has-property zip-ties long) (has-property duct-tape sticky) (has-property noodles flexible) (has-property bucket container)
    (has-property mop short)             ; @stated "the mop handle is too short to reach the entire pool"
    (tow-line rope)                      ; @hidden
    (catches mesh)                       ; @hidden
  )
  (:goal (not (in-gap leaves pool))))
