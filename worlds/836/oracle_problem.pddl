(define (problem book-836)
  (:domain everyday-oracle)
  (:objects phone-cord shoelace belt candle book - physobj
            room - location
            pages-together - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at phone-cord room) (placed-at shoelace room) (placed-at belt room) (placed-at candle room) (placed-at book room)
    (has-property phone-cord graspable) (has-property shoelace graspable) (has-property belt graspable) (has-property candle graspable) (has-property book graspable)
    (has-property shoelace flexible) (has-property belt flexible) (has-property candle soft) (has-property phone-cord flexible)
    (has-property phone-cord long)       ; @stated "a long, rotary phone cord"
    (has-property belt short)            ; @stated "the belt is too short to secure around the book"
    (in-state book broken)               ; @stated "Its binding has fallen apart"
    (binds-book phone-cord book pages-together)   ; @hidden
    (binds-book shoelace book pages-together)     ; @hidden
  )
  (:goal (achieved pages-together)))
