(define (problem keys-1149)
  (:domain everyday-oracle)
  (:objects plastic-bag paper-clip chopsticks toothbrush magnet duct-tape string spoon paper-cup drain keys - physobj
            street - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at street)
    (placed-at plastic-bag street) (placed-at paper-clip street) (placed-at chopsticks street) (placed-at toothbrush street) (placed-at magnet street) (placed-at duct-tape street) (placed-at string street) (placed-at spoon street) (placed-at paper-cup street) (placed-at drain street)
    (has-property plastic-bag graspable) (has-property paper-clip graspable) (has-property chopsticks graspable) (has-property toothbrush graspable) (has-property magnet graspable) (has-property duct-tape graspable) (has-property string graspable) (has-property spoon graspable) (has-property paper-cup graspable)
    (in-gap keys drain) (out-of-reach keys)   ; "dropped your keys down a narrow drain"
    (has-property keys graspable) (has-property drain has-gap) (has-property string flexible) (has-property string long) (has-property paper-clip metal)
    (has-property duct-tape sticky) (has-property chopsticks rigid) (has-property keys metal)
    (has-property magnet weak)           ; @stated "a weak magnet"
    (ties-to string paper-clip) (ties-to string magnet)   ; @hidden
    (line string)                        ; @hidden
    (hook-when-modified paper-clip)      ; @hidden
  )
  (:goal (holding keys)))
