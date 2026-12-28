(define (problem flow-1011)
  (:domain everyday-agent)
  (:objects hammer bucket water-bottle nail duct-tape shovel rope paint-can hose - physobj
            hill-base hilltop - location
            flow-started - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hill-base)
    (placed-at hammer hill-base) (placed-at bucket hill-base) (placed-at water-bottle hill-base) (placed-at nail hill-base) (placed-at duct-tape hill-base) (placed-at shovel hill-base) (placed-at rope hill-base) (placed-at paint-can hill-base) (placed-at hose hill-base)
    (in-state hose broken)               ; @stated "the hose is crimped or damaged"
  )
  (:goal (achieved flow-started)))
