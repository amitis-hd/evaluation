(define (problem ball-2070)
  (:domain everyday-agent)
  (:objects chips rope water-bottle broom frisbee blanket ball - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at chips park) (placed-at rope park) (placed-at water-bottle park) (placed-at broom park) (placed-at frisbee park) (placed-at blanket park)
    (placed-at ball park) (high ball) (out-of-reach ball)
    (has-property broom long)            ; @stated "a broom with a 5 ft long wooden handle"
    (has-property blanket large)         ; @stated "a large, cotton picnic blanket"
  )
  (:goal (holding ball)))
