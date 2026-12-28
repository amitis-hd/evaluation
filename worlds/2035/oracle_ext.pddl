; 2035: pitting an avocado with a blunt knife.
(define (extension avo-2035)
  (:predicates (splits ?k - physobj) (halved ?a - physobj) (pit-goal ?a - physobj ?g - goal))
  (:refine dab
    :effect (when (and (splits ?o) (has-property ?s soft)) (halved ?s)))
  (:refine press
    :effect (forall (?g - goal) (when (and (halved ?o) (pit-goal ?o ?g)) (achieved ?g)))))
