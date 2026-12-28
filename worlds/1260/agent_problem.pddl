(define (problem pillow-1260)
  (:domain everyday-agent)
  (:objects hanger safety-pin t-shirts paintbrush needle measuring-spoon shoelaces pillowcase pillow thread - physobj
            room - location
            pillow-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at hanger room) (placed-at safety-pin room) (placed-at t-shirts room) (placed-at paintbrush room) (placed-at needle room) (placed-at measuring-spoon room) (placed-at shoelaces room) (placed-at pillowcase room) (placed-at pillow room)
    (placed-at thread t-shirts) (part-of thread t-shirts)
    (in-state pillow broken)             ; @stated "a shredded pillow"
    (has-property shoelaces large)       ; @stated "the shoelaces are too thick to fit through the eye of the needle"
  )
  (:goal (achieved pillow-mended)))
