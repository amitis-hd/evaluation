(define (problem soup-1152)
  (:domain everyday-oracle)
  (:objects paper-plate cotton-swab sponge napkin straw serving-spoon fork juice-ice soup - physobj
            table - location
            soup-cool - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at paper-plate table) (placed-at cotton-swab table) (placed-at sponge table) (placed-at napkin table) (placed-at straw table) (placed-at serving-spoon table) (placed-at fork table) (placed-at juice-ice table) (placed-at soup table)
    (has-property paper-plate graspable) (has-property cotton-swab graspable) (has-property sponge graspable) (has-property napkin graspable) (has-property straw graspable) (has-property serving-spoon graspable) (has-property fork graspable) (has-property juice-ice graspable)
    (has-property soup hot) (has-property soup liquid) (has-property paper-plate thin) (has-property paper-plate rigid) (has-property serving-spoon metal)
    (has-property sponge absorbent) (has-property napkin absorbent)
    (fans paper-plate soup soup-cool)    ; @hidden
    (stirs-cool serving-spoon soup soup-cool)   ; @hidden
    (changes-taste juice-ice soup)       ; @hidden
  )
  (:goal (and (achieved soup-cool) (not (in-state soup modified)))))
