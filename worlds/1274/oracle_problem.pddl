(define (problem hoop-1274)
  (:domain everyday-oracle)
  (:objects hammer hula-hoop carabiner duct-tape wire beach-ball rope stepladder trash-can backboard - physobj
            court - location
            hoop-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at court)
    (placed-at hammer court) (placed-at hula-hoop court) (placed-at carabiner court) (placed-at duct-tape court) (placed-at wire court) (placed-at beach-ball court) (placed-at rope court) (placed-at stepladder court) (placed-at trash-can court)
    (has-property hammer graspable) (has-property hula-hoop graspable) (has-property carabiner graspable) (has-property duct-tape graspable) (has-property wire graspable) (has-property beach-ball graspable) (has-property rope graspable) (has-property stepladder graspable) (has-property trash-can graspable)
    (placed-at backboard court) (high backboard) (has-property stepladder supports-weight) (has-property wire flexible) (has-property wire thin)
    (has-property rope flexible) (has-property rope long) (has-property carabiner metal) (has-property trash-can container)
    (in-state backboard broken)          ; @stated "The hoop for your basketball game is broken"
    (has-property duct-tape weak)        ; @stated "duct tape which doesn't have enough adhesive"
    (fastens wire) (fastens rope)        ; @hidden
    (hoop-candidate hula-hoop) (hoop-candidate trash-can)   ; @hidden
    (mount-site backboard hoop-up)       ; @hidden
  )
  (:goal (achieved hoop-up)))
