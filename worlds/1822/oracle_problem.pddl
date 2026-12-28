(define (problem map-1822)
  (:domain everyday-oracle)
  (:objects pen feather compass cotton thermos tape map-pieces - physobj
            boat - location
            map-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at pen boat) (placed-at feather boat) (placed-at compass boat) (placed-at cotton boat) (placed-at thermos boat) (placed-at tape boat) (placed-at map-pieces boat)
    (has-property pen graspable) (has-property feather graspable) (has-property compass graspable) (has-property cotton graspable) (has-property thermos graspable) (has-property tape graspable) (has-property map-pieces graspable)
    (has-property tape sticky) (has-property map-pieces thin) (has-property thermos container)
    (in-state map-pieces broken)         ; @stated "it's ripped into four uneven pieces"
    (in-state pen broken)                ; @stated "a pen out of ink"
    (has-property cotton absorbent)      ; @stated "a wet roll of cotton that's too soggy to use immediately"
    (has-property tape weak)             ; @stated "scotch tape that's not strong enough to hold itself in the heavy winds"
    (mends tape map-pieces map-fixed)    ; @hidden
  )
  (:goal (achieved map-fixed)))
