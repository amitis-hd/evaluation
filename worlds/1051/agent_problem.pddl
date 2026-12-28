(define (problem lens-1051)
  (:domain everyday-agent)
  (:objects paperclip balloon plastic-wrap rubber-band cardboard cookies water - physobj
            classroom - location
            lens-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at classroom)
    (placed-at paperclip classroom) (placed-at balloon classroom) (placed-at plastic-wrap classroom) (placed-at rubber-band classroom) (placed-at cardboard classroom) (placed-at cookies classroom) (placed-at water classroom)
    (in-state balloon broken)            ; @stated "a balloon ... has a tiny hole in it"
  )
  (:goal (achieved lens-made)))
