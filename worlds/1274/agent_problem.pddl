(define (problem hoop-1274)
  (:domain everyday-agent)
  (:objects hammer hula-hoop carabiner duct-tape wire beach-ball rope stepladder trash-can backboard - physobj
            court - location
            hoop-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at court)
    (placed-at hammer court) (placed-at hula-hoop court) (placed-at carabiner court) (placed-at duct-tape court) (placed-at wire court) (placed-at beach-ball court) (placed-at rope court) (placed-at stepladder court) (placed-at trash-can court)
    (placed-at backboard court) (high backboard)
    (in-state backboard broken)          ; @stated "The hoop for your basketball game is broken"
    (has-property duct-tape weak)        ; @stated "duct tape which doesn't have enough adhesive"
  )
  (:goal (achieved hoop-up)))
