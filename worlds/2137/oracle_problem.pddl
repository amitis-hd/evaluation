(define (problem match-2137)
  (:domain everyday-oracle)
  (:objects knife plastic-bag jar towel paper match tin-can - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at knife camp) (placed-at plastic-bag camp) (placed-at jar camp) (placed-at towel camp) (placed-at paper camp) (placed-at match camp) (placed-at tin-can camp)
    (has-property knife graspable) (has-property plastic-bag graspable) (has-property jar graspable) (has-property towel graspable) (has-property paper graspable) (has-property match graspable)
    (has-property tin-can container) (has-property tin-can metal) (has-property paper flexible) (has-property jar container)
    (has-property knife blunt)           ; @stated "a blunt knife"
    (in-state plastic-bag broken)        ; @stated "a plastic bag that is perforated"
    (has-property jar small)             ; @stated "an empty glass jar with a tiny opening"
    (has-property towel liquid)          ; @stated "a cotton beach towel that is quite damp"
    (has-property tin-can sharp)         ; @stated "a tin can with sharp and rusty edges"
    (has-property paper soft)            ; @stated "some paper trash that is not fully dry"
    (tinder paper) (striker match) (windbreak tin-can) (light-goal tin-can fire-lit)   ; @hidden
  )
  (:goal (achieved fire-lit)))
