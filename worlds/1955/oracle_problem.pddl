(define (problem lace-1955)
  (:domain everyday-oracle)
  (:objects watch plastic-bag compass floss punch-tape shoe - physobj
            trail - location
            shoe-laced - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at watch trail) (placed-at plastic-bag trail) (placed-at compass trail) (placed-at floss trail) (placed-at punch-tape trail) (placed-at shoe trail)
    (has-property watch graspable) (has-property plastic-bag graspable) (has-property compass graspable) (has-property floss graspable) (has-property punch-tape graspable)
    (has-property plastic-bag flexible) (has-property floss flexible) (has-property shoe has-gap)
    (has-property watch thin)            ; @stated "a wristwatch with a thin strap"
    (in-state plastic-bag broken)        ; @stated "a plastic bag with small holes in it"
    (has-property compass rigid)         ; @stated "a basic compass that is not flexible"
    (has-property floss weak)            ; @stated "may not be strong enough to fully secure your shoes"
    (has-property punch-tape rigid)      ; @stated "a roll of stiff punch tape"
    (cord-when-twisted plastic-bag) (cord-when-twisted floss) (lace-goal shoe shoe-laced)   ; @hidden
  )
  (:goal (achieved shoe-laced)))
