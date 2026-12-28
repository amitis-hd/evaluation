(define (problem teeth-1310)
  (:domain everyday-agent)
  (:objects baking-soda stirrer towel washcloth floss toothpaste straw gum - physobj
            hotel - location
            teeth-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hotel)
    (placed-at baking-soda hotel) (placed-at stirrer hotel) (placed-at towel hotel) (placed-at washcloth hotel) (placed-at floss hotel) (placed-at toothpaste hotel) (placed-at straw hotel) (placed-at gum hotel)
  )
  (:goal (achieved teeth-clean)))
