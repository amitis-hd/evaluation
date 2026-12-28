(define (problem lemon-seafood-nofork)
  (:domain lemon-oracle)
  (:objects lemon - fruit
            bag bottle - container
            seafood - food
            table - surface)
  (:init (whole lemon) (on-surface lemon table)
         
         (flexible bag) (wide-opening bag) (intact bag) (on-surface bag table)
         (rigid bottle) (cylindrical bottle) (on-surface bottle table))
  (:goal (juice-on seafood)))
