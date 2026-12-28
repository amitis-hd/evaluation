; 319: reach files on a high office shelf (above the laden bookshelf).
(define (extension shelf-319)
  (:predicates
    (anchor ?a - physobj)        ; heavy and steady enough to brace against
    (tips-over ?p - physobj)     ; tips over if climbed
    (too-low ?p - physobj))      ; standing on it does not bring the shelf in reach
  ; bracing a wobbly object against an anchor steadies it
  (:refine connectTwoObjects
    :effect (and (when (anchor ?b) (in-state ?a steadied))
                 (when (anchor ?a) (in-state ?b steadied))))
  (:refine climbOnObject
    :effect (when (tips-over ?o) (and (fallen) (not (standing-on ?o)) (not (elevated)) (on-ground))))
  (:refine pickup
    :precondition (or (not (high ?o))
                      (not (exists (?b - physobj) (and (standing-on ?b) (too-low ?b))))))
  ; a floppy cable cannot knock anything off a shelf: only a long RIGID tool can
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (has-property ?t long) (has-property ?t rigid)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (high ?x)) (not (out-of-reach ?x))))))))
