(define (problem carb-1645)
  (:domain everyday-oracle)
  (:objects sandwich-box toothbrush mug rag coke carburetor umbrella cola rib - physobj
            garage - location
            carb-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at sandwich-box garage) (placed-at toothbrush garage) (placed-at mug garage) (placed-at rag garage) (placed-at coke garage) (placed-at carburetor garage) (placed-at umbrella garage)
    (has-property sandwich-box graspable) (has-property toothbrush graspable) (has-property mug graspable) (has-property rag graspable) (has-property coke graspable) (has-property carburetor graspable)
    (inside cola coke) (has-property cola liquid) (has-property coke container) (has-property sandwich-box container) (has-property mug container)
    (placed-at rib umbrella) (part-of rib umbrella) (has-property rib graspable) (has-property rib thin) (has-property rib metal)
    (has-property toothbrush soft)       ; @stated "a toothbrush with soft bristles"
    (has-property rag weak)              ; @stated "a rag that is heavily soiled"
    (in-state umbrella broken)           ; @stated "an umbrella with a broken rib"
    (has-property carburetor small)      ; @stated "Flow passages in the carburetor are too small and intricate"
    (solvent cola) (soak-bath sandwich-box) (pick rib)   ; @hidden
    (carb-goal carburetor carb-clean)    ; @hidden
  )
  (:goal (achieved carb-clean)))
