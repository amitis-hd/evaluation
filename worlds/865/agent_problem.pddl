(define (problem screw-865)
  (:domain everyday-agent)
  (:objects zip-tie rubber-band screwdriver chopsticks straw string masking-tape recess - physobj
            garage - location
            screw-tight - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at zip-tie garage) (placed-at rubber-band garage) (placed-at screwdriver garage) (placed-at chopsticks garage) (placed-at straw garage) (placed-at string garage) (placed-at masking-tape garage) (placed-at recess garage)
    (has-property screwdriver short)     ; @stated "a short screwdriver with a flat head"
  )
  (:goal (achieved screw-tight)))
