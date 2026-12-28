(define (problem fish-1088)
  (:domain everyday-oracle)
  (:objects safety-pin towel knife bread tuna bottle-cap string branch water fish - physobj
            bank - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bank)
    (placed-at safety-pin bank) (placed-at towel bank) (placed-at knife bank) (placed-at bread bank) (placed-at tuna bank) (placed-at bottle-cap bank) (placed-at string bank) (placed-at branch bank) (placed-at water bank)
    (has-property safety-pin graspable) (has-property towel graspable) (has-property knife graspable) (has-property bread graspable) (has-property tuna graspable) (has-property bottle-cap graspable) (has-property string graspable) (has-property branch graspable)
    (in-gap fish water) (out-of-reach fish)   ; "catch a fish"
    (has-property fish graspable) (has-property water has-gap) (has-property string flexible) (has-property string long) (has-property knife sharp)
    (has-property safety-pin metal) (has-property safety-pin sharp) (has-property bread soft) (has-property tuna container) (has-property tuna openable)
    (has-property branch short)          ; @stated "the branch is too short to reach the water"
    (ties-to string safety-pin)          ; @hidden
    (line string)                        ; @hidden
    (hook-when-modified safety-pin)      ; @hidden
    (bait bread)                         ; @hidden
    (bites fish)                         ; @hidden
  )
  (:goal (holding fish)))
