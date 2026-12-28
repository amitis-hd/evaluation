(define (problem ball-2070)
  (:domain everyday-oracle)
  (:objects chips rope water-bottle broom frisbee blanket ball - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at chips park) (placed-at rope park) (placed-at water-bottle park) (placed-at broom park) (placed-at frisbee park) (placed-at blanket park)
    (has-property chips graspable) (has-property rope graspable) (has-property water-bottle graspable) (has-property broom graspable) (has-property frisbee graspable) (has-property blanket graspable)
    (placed-at ball park) (high ball) (out-of-reach ball) (has-property ball graspable) (has-property broom rigid) (has-property rope flexible)
    (has-property broom long)            ; @stated "a broom with a 5 ft long wooden handle"
    (has-property blanket large)         ; @stated "a large, cotton picnic blanket"
    (dense-tree ball)                    ; @hidden
  )
  (:goal (holding ball)))
