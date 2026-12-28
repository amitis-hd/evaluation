(define (problem alarm-1148)
  (:domain everyday-agent)
  (:objects baseball rubber-band mirror glass candle phone chalk metronome bed - physobj
            bedroom - location
            woke-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at baseball bedroom) (placed-at rubber-band bedroom) (placed-at mirror bedroom) (placed-at glass bedroom) (placed-at candle bedroom) (placed-at phone bedroom) (placed-at chalk bedroom) (placed-at metronome bedroom) (placed-at bed bedroom)
    (in-state phone broken)              ; @stated "a phone with a broken speaker"
    (in-state metronome broken)          ; @stated "a metronome with a broken handle"
  )
  (:goal (achieved woke-up)))
