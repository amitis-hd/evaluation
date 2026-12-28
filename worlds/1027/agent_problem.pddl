(define (problem boat-1027)
  (:domain everyday-agent)
  (:objects book towel fishing-rod snorkel soda-can sunblock lunchbox cutting-board leak - physobj
            boat - location
            leak-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at book boat) (placed-at towel boat) (placed-at fishing-rod boat) (placed-at snorkel boat) (placed-at soda-can boat) (placed-at sunblock boat) (placed-at lunchbox boat) (placed-at cutting-board boat) (placed-at leak boat)
    (in-state cutting-board broken)      ; @stated "a wooden cutting board with a large crack in it"
  )
  (:goal (achieved leak-fixed)))
