(define (problem fence-1164)
  (:domain everyday-agent)
  (:objects weed-whacker shovel tie-wire lawn-mower broom-stick bungee-cords hammer fence-board - physobj
            garden - location
            fence-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at weed-whacker garden) (placed-at shovel garden) (placed-at tie-wire garden) (placed-at lawn-mower garden) (placed-at broom-stick garden) (placed-at bungee-cords garden) (placed-at hammer garden) (placed-at fence-board garden)
    (in-state fence-board broken)        ; @stated "A board in your fence is loose"
    (in-state tie-wire broken)           ; @stated "old garden tie wire that is rusty and breaks easily"
  )
  (:goal (achieved fence-fixed)))
