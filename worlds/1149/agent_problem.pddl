(define (problem keys-1149)
  (:domain everyday-agent)
  (:objects plastic-bag paper-clip chopsticks toothbrush magnet duct-tape string spoon paper-cup drain keys - physobj
            street - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at street)
    (placed-at plastic-bag street) (placed-at paper-clip street) (placed-at chopsticks street) (placed-at toothbrush street) (placed-at magnet street) (placed-at duct-tape street) (placed-at string street) (placed-at spoon street) (placed-at paper-cup street) (placed-at drain street)
    (in-gap keys drain) (out-of-reach keys)   ; "dropped your keys down a narrow drain"
    (has-property magnet weak)           ; @stated "a weak magnet"
  )
  (:goal (holding keys)))
