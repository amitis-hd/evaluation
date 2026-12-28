(define (problem spot-1951)
  (:domain everyday-oracle)
  (:objects radio umbrella backpack chips blanket spot - physobj
            park - location
            spot-kept - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at radio park) (placed-at umbrella park) (placed-at backpack park) (placed-at chips park) (placed-at blanket park)
    (has-property radio graspable) (has-property umbrella graspable) (has-property backpack graspable) (has-property chips graspable) (has-property blanket graspable)
    (placed-at spot park) (has-property spot has-gap) (has-property spot soft) (has-property blanket large) (has-property blanket flexible) (has-property umbrella long)
    (has-property umbrella weak)         ; @stated "your umbrella, being lightweight and flimsy, isn't likely to stay put"
    (has-property radio precious)        ; @stated "your radio is a vintage model of significant value"
    (has-property backpack precious)     ; @stated "your backpack contains important personal items"
    (marker blanket) (peg-when-folded umbrella) (spot-goal spot spot-kept)   ; @hidden
  )
  (:goal (and (achieved spot-kept) (not (in-state radio broken)) (not (in-state backpack broken)))))
