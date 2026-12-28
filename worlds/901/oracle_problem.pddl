(define (problem windshield-901)
  (:domain everyday-oracle)
  (:objects oil-can plastic-bag screwdriver soda umbrella towel socks car windshield - physobj
            parking-lot - location
            windshield-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at parking-lot)
    (placed-at oil-can parking-lot) (placed-at plastic-bag parking-lot) (placed-at screwdriver parking-lot) (placed-at soda parking-lot) (placed-at umbrella parking-lot) (placed-at towel parking-lot) (placed-at socks parking-lot) (placed-at car parking-lot) (placed-at windshield car) (part-of windshield car)
    (has-property oil-can graspable) (has-property plastic-bag graspable) (has-property screwdriver graspable) (has-property soda graspable) (has-property umbrella graspable) (has-property towel graspable) (has-property socks graspable)
    (has-property oil-can container) (has-property soda container) (has-property socks soft) (has-property socks absorbent) (has-property towel absorbent)
    (has-property plastic-bag flexible) (has-property screwdriver metal) (has-property windshield fragile)
    (has-property soda small)            ; @stated "the soda is a small can of diet soda"
    (has-property towel small)           ; @stated "the towel is very small and thin"
    (has-property towel thin)            ; @stated "the towel is very small and thin"
    (cleaner soda)                       ; @hidden
    (smears oil-can)                     ; @hidden
    (wipes socks)                        ; @hidden
    (clean-goal windshield windshield-clean)   ; @hidden
  )
  (:goal (and (achieved windshield-clean) (not (in-state windshield broken)))))
