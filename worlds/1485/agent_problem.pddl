(define (problem curls-1485)
  (:domain everyday-agent)
  (:objects spray-bottle lotion chopsticks socks rolls gel hair - physobj
            bedroom - location
            curled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at spray-bottle bedroom) (placed-at lotion bedroom) (placed-at chopsticks bedroom) (placed-at socks bedroom) (placed-at rolls bedroom) (placed-at gel bedroom) (placed-at hair bedroom)
    (has-property lotion heavy)          ; @stated "an ultra-moisturizing one which tends to weigh your hair down"
    (has-property chopsticks thin)       ; @stated "quite thin and offer less surface area for bigger curls"
  )
  (:goal (achieved curled)))
