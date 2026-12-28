(define (problem book-836)
  (:domain everyday-agent)
  (:objects phone-cord shoelace belt candle book - physobj
            room - location
            pages-together - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at phone-cord room) (placed-at shoelace room) (placed-at belt room) (placed-at candle room) (placed-at book room)
    (has-property phone-cord long)       ; @stated "a long, rotary phone cord"
    (has-property belt short)            ; @stated "the belt is too short to secure around the book"
    (in-state book broken)               ; @stated "Its binding has fallen apart"
  )
  (:goal (achieved pages-together)))
