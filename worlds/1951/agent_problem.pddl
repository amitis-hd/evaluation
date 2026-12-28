(define (problem spot-1951)
  (:domain everyday-agent)
  (:objects radio umbrella backpack chips blanket spot - physobj
            park - location
            spot-kept - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at radio park) (placed-at umbrella park) (placed-at backpack park) (placed-at chips park) (placed-at blanket park)
    (placed-at spot park)
    (has-property umbrella weak)         ; @stated "your umbrella, being lightweight and flimsy, isn't likely to stay put"
    (has-property radio precious)        ; @stated "your radio is a vintage model of significant value"
    (has-property backpack precious)     ; @stated "your backpack contains important personal items"
  )
  (:goal (and (achieved spot-kept) (not (in-state radio broken)) (not (in-state backpack broken)))))
