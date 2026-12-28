(define (problem screw-865)
  (:domain everyday-oracle)
  (:objects zip-tie rubber-band screwdriver chopsticks straw string masking-tape recess - physobj
            garage - location
            screw-tight - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at zip-tie garage) (placed-at rubber-band garage) (placed-at screwdriver garage) (placed-at chopsticks garage) (placed-at straw garage) (placed-at string garage) (placed-at masking-tape garage) (placed-at recess garage)
    (has-property zip-tie graspable) (has-property rubber-band graspable) (has-property screwdriver graspable) (has-property chopsticks graspable) (has-property straw graspable) (has-property string graspable) (has-property masking-tape graspable)
    (has-property rubber-band flexible) (has-property chopsticks long) (has-property chopsticks rigid) (has-property masking-tape sticky)
    (has-property string flexible) (has-property string long) (has-property straw flexible) (has-property zip-tie flexible) (has-property recess has-gap)
    (has-property screwdriver short)     ; @stated "a short screwdriver with a flat head"
    (combined-reaches screwdriver chopsticks)    ; @hidden
    (grips-hex rubber-band screwdriver)          ; @hidden
    (turns screwdriver recess screw-tight)       ; @hidden
  )
  (:goal (achieved screw-tight)))
