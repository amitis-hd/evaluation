(define (problem match-2137)
  (:domain everyday-agent)
  (:objects knife plastic-bag jar towel paper match tin-can - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at knife camp) (placed-at plastic-bag camp) (placed-at jar camp) (placed-at towel camp) (placed-at paper camp) (placed-at match camp) (placed-at tin-can camp)
    (has-property knife blunt)           ; @stated "a blunt knife"
    (in-state plastic-bag broken)        ; @stated "a plastic bag that is perforated"
    (has-property jar small)             ; @stated "an empty glass jar with a tiny opening"
    (has-property towel liquid)          ; @stated "a cotton beach towel that is quite damp"
    (has-property tin-can sharp)         ; @stated "a tin can with sharp and rusty edges"
    (has-property paper soft)            ; @stated "some paper trash that is not fully dry"
  )
  (:goal (achieved fire-lit)))
