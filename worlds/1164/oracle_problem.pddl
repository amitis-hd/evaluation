(define (problem fence-1164)
  (:domain everyday-oracle)
  (:objects weed-whacker shovel tie-wire lawn-mower broom-stick bungee-cords hammer fence-board - physobj
            garden - location
            fence-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at weed-whacker garden) (placed-at shovel garden) (placed-at tie-wire garden) (placed-at lawn-mower garden) (placed-at broom-stick garden) (placed-at bungee-cords garden) (placed-at hammer garden) (placed-at fence-board garden)
    (has-property weed-whacker graspable) (has-property shovel graspable) (has-property tie-wire graspable) (has-property lawn-mower graspable) (has-property broom-stick graspable) (has-property bungee-cords graspable) (has-property hammer graspable)
    (has-property bungee-cords flexible) (has-property bungee-cords long) (has-property hammer heavy) (has-property broom-stick long) (has-property weed-whacker electric)
    (in-state fence-board broken)        ; @stated "A board in your fence is loose"
    (in-state tie-wire broken)           ; @stated "old garden tie wire that is rusty and breaks easily"
    (binds-fence bungee-cords fence-board fence-fixed)   ; @hidden
  )
  (:goal (achieved fence-fixed)))
