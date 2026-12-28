(define (problem fish-1088)
  (:domain everyday-agent)
  (:objects safety-pin towel knife bread tuna bottle-cap string branch water fish - physobj
            bank - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bank)
    (placed-at safety-pin bank) (placed-at towel bank) (placed-at knife bank) (placed-at bread bank) (placed-at tuna bank) (placed-at bottle-cap bank) (placed-at string bank) (placed-at branch bank) (placed-at water bank)
    (in-gap fish water) (out-of-reach fish)   ; "catch a fish"
    (has-property branch short)          ; @stated "the branch is too short to reach the water"
  )
  (:goal (holding fish)))
