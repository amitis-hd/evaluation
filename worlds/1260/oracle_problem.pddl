(define (problem pillow-1260)
  (:domain everyday-oracle)
  (:objects hanger safety-pin t-shirts paintbrush needle measuring-spoon shoelaces pillowcase pillow thread - physobj
            room - location
            pillow-mended - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at hanger room) (placed-at safety-pin room) (placed-at t-shirts room) (placed-at paintbrush room) (placed-at needle room) (placed-at measuring-spoon room) (placed-at shoelaces room) (placed-at pillowcase room) (placed-at pillow room)
    (has-property hanger graspable) (has-property safety-pin graspable) (has-property t-shirts graspable) (has-property paintbrush graspable) (has-property needle graspable) (has-property measuring-spoon graspable) (has-property shoelaces graspable) (has-property pillowcase graspable)
    (placed-at thread t-shirts) (part-of thread t-shirts) (has-property thread graspable) (has-property thread thin) (has-property thread flexible)
    (has-property needle sharp) (has-property needle has-gap) (has-property shoelaces flexible) (has-property pillowcase flexible)
    (in-state pillow broken)             ; @stated "a shredded pillow"
    (has-property shoelaces large)       ; @stated "the shoelaces are too thick to fit through the eye of the needle"
    (threads thread needle)              ; @hidden
    (mends needle pillow pillow-mended)  ; @hidden
  )
  (:goal (achieved pillow-mended)))
