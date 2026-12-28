(define (problem alarm-1148)
  (:domain everyday-oracle)
  (:objects baseball rubber-band mirror glass candle phone chalk metronome bed - physobj
            bedroom - location
            woke-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at baseball bedroom) (placed-at rubber-band bedroom) (placed-at mirror bedroom) (placed-at glass bedroom) (placed-at candle bedroom) (placed-at phone bedroom) (placed-at chalk bedroom) (placed-at metronome bedroom) (placed-at bed bedroom)
    (has-property baseball graspable) (has-property rubber-band graspable) (has-property mirror graspable) (has-property glass graspable) (has-property candle graspable) (has-property phone graspable) (has-property chalk graspable) (has-property metronome graspable)
    (has-property glass container) (has-property glass rigid) (has-property candle hot) (has-property phone electric) (has-property mirror fragile)
    (has-property bed supports-weight)
    (in-state phone broken)              ; @stated "a phone with a broken speaker"
    (in-state metronome broken)          ; @stated "a metronome with a broken handle"
    (vibration-alarm phone)              ; @hidden
    (wakes-near bed woke-up) (wakes-near glass woke-up)   ; @hidden
  )
  (:goal (achieved woke-up)))
