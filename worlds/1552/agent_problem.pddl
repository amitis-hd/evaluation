(define (problem steering-1552)
  (:domain everyday-agent)
  (:objects balloon umbrella glove lubricant-can paper-towels straw steering - physobj
            bus - location
            steering-freed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bus)
    (placed-at balloon bus) (placed-at umbrella bus) (placed-at glove bus) (placed-at lubricant-can bus) (placed-at paper-towels bus) (placed-at straw bus) (placed-at steering bus)
    (in-state steering broken)           ; @stated "your steering got jammed while driving, and it's now very stiff"
    (has-property balloon weak)          ; @stated "a deflated balloon with weak elasticity"
    (in-state umbrella broken)           ; @stated "an umbrella with a bent handle"
    (in-state glove broken)              ; @stated "a rubber glove with a small tear"
    (in-state lubricant-can broken)      ; @stated "the spray head is missing"
    (in-state straw broken)              ; @stated "clogged with something sticky and cannot be unclogged"
    (has-property paper-towels thin)     ; @stated "a thin roll of paper towels"
  )
  (:goal (achieved steering-freed)))
