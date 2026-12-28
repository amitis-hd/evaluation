(define (problem carb-1645)
  (:domain everyday-agent)
  (:objects sandwich-box toothbrush mug rag coke carburetor umbrella cola rib - physobj
            garage - location
            carb-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at sandwich-box garage) (placed-at toothbrush garage) (placed-at mug garage) (placed-at rag garage) (placed-at coke garage) (placed-at carburetor garage) (placed-at umbrella garage)
    (inside cola coke)
    (placed-at rib umbrella) (part-of rib umbrella)
    (has-property toothbrush soft)       ; @stated "a toothbrush with soft bristles"
    (has-property rag weak)              ; @stated "a rag that is heavily soiled"
    (in-state umbrella broken)           ; @stated "an umbrella with a broken rib"
    (has-property carburetor small)      ; @stated "Flow passages in the carburetor are too small and intricate"
  )
  (:goal (achieved carb-clean)))
