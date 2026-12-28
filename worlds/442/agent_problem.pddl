(define (problem pasta-442)
  (:domain everyday-agent)
  (:objects lid cutting-board oven-mitt ziploc tongs cookie-sheet pot pasta - physobj
            kitchen - location
            pasta-drained - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at lid kitchen) (placed-at cutting-board kitchen) (placed-at oven-mitt kitchen) (placed-at ziploc kitchen) (placed-at tongs kitchen) (placed-at cookie-sheet kitchen) (placed-at pot kitchen) (placed-at pasta pot) (inside pasta pot)
    (has-property pot hot)                ; @stated "the boiling water from your cooked pasta"
  )
  (:goal (achieved pasta-drained)))
