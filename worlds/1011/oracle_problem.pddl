(define (problem flow-1011)
  (:domain everyday-oracle)
  (:objects hammer bucket water-bottle nail duct-tape shovel rope paint-can hose - physobj
            hill-base hilltop - location
            flow-started - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hill-base)
    (placed-at hammer hill-base) (placed-at bucket hill-base) (placed-at water-bottle hill-base) (placed-at nail hill-base) (placed-at duct-tape hill-base) (placed-at shovel hill-base) (placed-at rope hill-base) (placed-at paint-can hill-base) (placed-at hose hill-base)
    (has-property hammer graspable) (has-property bucket graspable) (has-property water-bottle graspable) (has-property nail graspable) (has-property duct-tape graspable) (has-property shovel graspable) (has-property rope graspable) (has-property paint-can graspable) (has-property hose graspable)
    (has-property water-bottle container) (has-property water-bottle large) (has-property nail sharp) (has-property nail small) (has-property bucket container)
    (has-property paint-can container) (has-property duct-tape sticky) (has-property rope flexible) (has-property hose long) (has-property hammer heavy)
    (in-state hose broken)               ; @stated "the hose is crimped or damaged"
    (pierces nail)                       ; @hidden
    (drips-when-pierced water-bottle)    ; @hidden
    (hilltop-of hilltop flow-started)    ; @hidden
  )
  (:goal (achieved flow-started)))
