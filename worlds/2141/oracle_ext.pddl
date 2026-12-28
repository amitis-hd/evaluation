; 2141: coffee without a filter. The saucepan has hot water.
(define (extension coffee-2141)
  (:predicates (filter-bag ?f - physobj) (bagged ?f - physobj) (brew-pan ?p - physobj) (brewed ?p - physobj) (serve-goal ?c - physobj ?g - goal))
  (:refine putOn
    :effect (and (when (and (filter-bag ?bottom) (has-property ?top granular)) (bagged ?bottom))
                 (when (and (bagged ?top) (brew-pan ?bottom)) (brewed ?bottom))))
  (:refine pour
    :effect (forall (?g - goal) (when (and (brewed ?src) (serve-goal ?dst ?g)) (achieved ?g)))))
