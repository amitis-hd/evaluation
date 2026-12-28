(define (problem letter-1607)
  (:domain everyday-agent)
  (:objects paperclip colored-pencil candle pen ruler sharpener paper - physobj
            desk - location
            letter-legible - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at paperclip desk) (placed-at colored-pencil desk) (placed-at candle desk) (placed-at pen desk) (placed-at ruler desk) (placed-at sharpener desk) (placed-at paper desk)
    (has-property paper weak)            ; @stated "faded blue paper"
    (in-state pen broken)                ; @stated "a ballpoint pen without ink"
    (has-property colored-pencil soft)   ; @stated "the soft colored pencil fails to produce any dark marks"
    (in-state ruler broken)              ; @stated "a bent plastic ruler"
  )
  (:goal (achieved letter-legible)))
