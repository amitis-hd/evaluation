(define (problem boat-1027)
  (:domain everyday-oracle)
  (:objects book towel fishing-rod snorkel soda-can sunblock lunchbox cutting-board leak - physobj
            boat - location
            leak-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at book boat) (placed-at towel boat) (placed-at fishing-rod boat) (placed-at snorkel boat) (placed-at soda-can boat) (placed-at sunblock boat) (placed-at lunchbox boat) (placed-at cutting-board boat) (placed-at leak boat)
    (has-property book graspable) (has-property towel graspable) (has-property fishing-rod graspable) (has-property snorkel graspable) (has-property soda-can graspable) (has-property sunblock graspable) (has-property lunchbox graspable) (has-property cutting-board graspable)
    (has-property towel absorbent) (has-property towel large) (has-property towel flexible) (has-property soda-can metal) (has-property lunchbox container)
    (has-property sunblock liquid) (has-property leak has-gap)
    (in-state cutting-board broken)      ; @stated "a wooden cutting board with a large crack in it"
    (plugs-when-folded towel leak leak-fixed)   ; @hidden
  )
  (:goal (achieved leak-fixed)))
