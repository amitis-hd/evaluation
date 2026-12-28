(define (problem spill-1316)
  (:domain everyday-agent)
  (:objects foam-pad spoon tablecloth gloves foil paper-plates spill - physobj
            dining-room - location
            spill-contained spill-cleaned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at dining-room)
    (placed-at foam-pad dining-room) (placed-at spoon dining-room) (placed-at tablecloth dining-room) (placed-at gloves dining-room) (placed-at foil dining-room) (placed-at paper-plates dining-room) (placed-at spill dining-room)
    (has-property foam-pad waterproof)   ; @stated "a non-absorbent foam pad"
    (has-property tablecloth porous)     ; @stated "a tablecloth made of a fine mesh material"
  )
  (:goal (and (achieved spill-contained) (achieved spill-cleaned))))
