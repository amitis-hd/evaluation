(define (problem bell-1522)
  (:domain everyday-oracle)
  (:objects drum-set microphone guitar stopwatch piano loudspeaker - physobj
            music-hall corridor office - location
            bell-rung - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at music-hall)
    (placed-at drum-set music-hall) (placed-at microphone music-hall) (placed-at guitar music-hall) (placed-at stopwatch music-hall) (placed-at piano music-hall)
    (has-property drum-set graspable) (has-property microphone graspable) (has-property guitar graspable) (has-property stopwatch graspable)
    (placed-at loudspeaker office) (has-property microphone electric) (has-property loudspeaker electric)
    (has-property piano electric)        ; @stated "both the piano and the stopwatch require electricity to function"
    (has-property stopwatch electric)    ; @stated "both the piano and the stopwatch require electricity to function"
    (has-property microphone short)      ; @stated "a microphone with a limited short-range pick-up"
    (loud drum-set) (hall-site corridor bell-rung)   ; @hidden
  )
  (:goal (achieved bell-rung)))
