(define (problem spill-1316)
  (:domain everyday-oracle)
  (:objects foam-pad spoon tablecloth gloves foil paper-plates spill - physobj
            dining-room - location
            spill-contained spill-cleaned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at dining-room)
    (placed-at foam-pad dining-room) (placed-at spoon dining-room) (placed-at tablecloth dining-room) (placed-at gloves dining-room) (placed-at foil dining-room) (placed-at paper-plates dining-room) (placed-at spill dining-room)
    (has-property foam-pad graspable) (has-property spoon graspable) (has-property tablecloth graspable) (has-property gloves graspable) (has-property foil graspable) (has-property paper-plates graspable)
    (has-property spill hot) (has-property spill liquid) (has-property foil flexible) (has-property foil metal) (has-property paper-plates rigid)
    (has-property gloves waterproof)
    (has-property foam-pad waterproof)   ; @stated "a non-absorbent foam pad"
    (has-property tablecloth porous)     ; @stated "a tablecloth made of a fine mesh material"
    (dam-when-modified foil) (dam foam-pad)   ; @hidden
    (scoop paper-plates)                 ; @hidden
    (spill-goals spill spill-contained spill-cleaned)   ; @hidden
  )
  (:goal (and (achieved spill-contained) (achieved spill-cleaned))))
