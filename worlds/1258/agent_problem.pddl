(define (problem balloon-1258)
  (:domain everyday-agent)
  (:objects balloon ruler scissors sticky-notes paper-clip pendant string cork bookshelf - physobj
            room - location
            balloon-shown - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at balloon room) (placed-at ruler room) (placed-at scissors room) (placed-at sticky-notes room) (placed-at paper-clip room) (placed-at pendant room) (placed-at string room) (placed-at cork room) (placed-at bookshelf room)
    (has-property bookshelf tall)        ; @stated "a tall bookshelf"
    (has-property pendant weak)          ; @stated "The pendant turns out to be too lightweight to act as a functional weight"
  )
  (:goal (achieved balloon-shown)))
