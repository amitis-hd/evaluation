(define (problem exit-737)
  (:domain everyday-oracle)
  (:objects noodles pool-cover towel life-vest cooler pool-water pool-wall - physobj
            pool - location
            got-out - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at noodles pool) (placed-at pool-cover pool) (placed-at towel pool) (placed-at life-vest pool) (placed-at cooler pool) (placed-at pool-water pool) (placed-at pool-wall pool)
    (has-property noodles graspable) (has-property pool-cover graspable) (has-property towel graspable) (has-property life-vest graspable) (has-property cooler graspable)
    (has-property cooler container) (has-property cooler supports-weight) (has-property cooler wobbly) (has-property towel absorbent)
    (has-property life-vest soft) (has-property pool-water liquid) (has-property pool-wall tall)
    (has-property noodles soft)          ; @stated "The pool noodles are too soft and flexible to hold any weight"
    (has-property noodles flexible)      ; @stated "The pool noodles are too soft and flexible to hold any weight"
    (in-state pool-cover broken)         ; @stated "the pool cover is torn"
    (water-source pool-water)            ; @hidden
    (sinks-when-filled cooler)           ; @hidden
    (step-for cooler pool-wall got-out)  ; @hidden
  )
  (:goal (and (achieved got-out) (not (fallen)))))
