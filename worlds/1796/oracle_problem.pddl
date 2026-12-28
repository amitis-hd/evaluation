(define (problem soda-1796)
  (:domain everyday-oracle)
  (:objects spatula ice towel beach-ball bag opener sodas - physobj
            patio - location
            sodas-cool - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at patio)
    (placed-at spatula patio) (placed-at ice patio) (placed-at towel patio) (placed-at beach-ball patio) (placed-at bag patio) (placed-at opener patio) (placed-at sodas patio)
    (has-property spatula graspable) (has-property ice graspable) (has-property towel graspable) (has-property beach-ball graspable) (has-property bag graspable) (has-property opener graspable)
    (has-property towel absorbent) (has-property towel large) (has-property towel flexible) (has-property ice small)
    (in-state bag broken)                ; @stated "a large plastic bag with numerous small holes"
    (chill ice) (insulates towel) (cool-goal sodas sodas-cool)   ; @hidden
  )
  (:goal (achieved sodas-cool)))
