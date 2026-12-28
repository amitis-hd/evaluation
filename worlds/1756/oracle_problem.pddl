(define (problem shelf-1756)
  (:domain everyday-oracle)
  (:objects volleyball spare-tire hoe rug rope plywood shelf engine-parts - physobj
            garage - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at volleyball garage) (placed-at spare-tire garage) (placed-at hoe garage) (placed-at rug garage) (placed-at rope garage) (placed-at plywood garage) (placed-at shelf garage)
    (has-property volleyball graspable) (has-property spare-tire graspable) (has-property hoe graspable) (has-property rug graspable) (has-property rope graspable) (has-property plywood graspable)
    (placed-at engine-parts shelf) (on engine-parts shelf) (has-property engine-parts graspable) (has-property engine-parts heavy)
    (in-state shelf broken)              ; @stated "Your old, rusty garage shelf ... is dangerously close to crashing"
    (has-property spare-tire weak)       ; @stated "a spare tire that cannot withstand the weight of the shelf"
    (in-state hoe broken)                ; @stated "a wooden garden hoe with a porous and splintered handle"
    (has-property rope weak)             ; @stated "a thin rope insufficient to support the shelf's weight"
    (in-state plywood broken)            ; @stated "a sizeable but warped piece of plywood"
  )
  (:goal (and (not (on engine-parts shelf)) (not (placed-at engine-parts shelf)) (not (holding engine-parts)))))
