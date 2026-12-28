(define (problem lemon-seafood-leaky)
  (:domain lemon-oracle)
  (:objects lemon - fruit
            fork - utensil
            bag bottle - container
            seafood - food
            table - surface)
  (:init (whole lemon) (on-surface lemon table)
         (sharp-points fork) (rigid fork)
         (flexible bag) (wide-opening bag) (intact bag) (has-hole bag) (on-surface bag table)
         (rigid bottle) (cylindrical bottle) (on-surface bottle table))
  (:goal (juice-on seafood)))
