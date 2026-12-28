(define (problem hair-1339)
  (:domain everyday-oracle)
  (:objects cardboard broken-comb toothbrush rubber-band towel hair-dryer fork sunblock hair - physobj
            hut - location
            hair-styled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hut)
    (placed-at cardboard hut) (placed-at broken-comb hut) (placed-at toothbrush hut) (placed-at rubber-band hut) (placed-at towel hut) (placed-at hair-dryer hut) (placed-at fork hut) (placed-at sunblock hut) (placed-at hair hut)
    (has-property cardboard graspable) (has-property broken-comb graspable) (has-property toothbrush graspable) (has-property rubber-band graspable) (has-property towel graspable) (has-property hair-dryer graspable) (has-property fork graspable) (has-property sunblock graspable)
    (has-property fork metal) (has-property towel absorbent) (has-property rubber-band flexible) (has-property hair-dryer electric) (has-property sunblock liquid)
    (in-state broken-comb broken)        ; @stated "a broken comb"
    (combs fork hair hair-styled) (combs broken-comb hair hair-styled) (combs toothbrush hair hair-styled)   ; @hidden
  )
  (:goal (achieved hair-styled)))
