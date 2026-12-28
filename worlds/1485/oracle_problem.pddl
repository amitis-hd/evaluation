(define (problem curls-1485)
  (:domain everyday-oracle)
  (:objects spray-bottle lotion chopsticks socks rolls gel hair - physobj
            bedroom - location
            curled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at spray-bottle bedroom) (placed-at lotion bedroom) (placed-at chopsticks bedroom) (placed-at socks bedroom) (placed-at rolls bedroom) (placed-at gel bedroom) (placed-at hair bedroom)
    (has-property spray-bottle graspable) (has-property lotion graspable) (has-property chopsticks graspable) (has-property socks graspable) (has-property rolls graspable) (has-property gel graspable)
    (has-property spray-bottle container) (has-property socks flexible) (has-property socks soft) (has-property gel liquid) (has-property lotion liquid)
    (has-property lotion heavy)          ; @stated "an ultra-moisturizing one which tends to weigh your hair down"
    (has-property chopsticks thin)       ; @stated "quite thin and offer less surface area for bigger curls"
    (dampens spray-bottle) (dampens gel) ; @hidden
    (roller socks hair curled) (roller rolls hair curled)   ; @hidden
  )
  (:goal (achieved curled)))
