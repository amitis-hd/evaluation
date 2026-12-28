; Actions a robot can execute and facts it can observe, for everyday physical tasks.
; Each action lists its usual preconditions and effects; in the real world it can have others.
;
; Conventions
;   The actor is implicit. It has two hands and two arms, which are constants.
;   You can climb only onto things that support your weight; you fall off anything wobbly
;   unless it has been steadied.
;   The top of anything tall or high is out of reach unless you are elevated.
;   "near ?o" means: holding ?o, standing at ?o, or ?o lies at / on the thing the actor is at.
;   A tool assembly: if the actor holds ?a and ?a is connected to ?b, the actor wields ?b too.
;   Goals use these generic predicates, or (achieved ?g) for a named goal state.
(define (domain everyday-oracle)
  (:requirements :strips :typing :negative-preconditions :disjunctive-preconditions :equality
                 :existential-preconditions :universal-preconditions :conditional-effects)
  (:types entity goal bodypart property objstate - object
          physobj location - entity
          hand arm - bodypart)
  (:constants left-hand right-hand - hand
              left-arm right-arm - arm
              graspable heavy fragile rigid flexible long short thin sharp blunt sticky absorbent
              soft waterproof container openable has-gap liquid granular hot electric powered magnetic metal
              hook-shaped climbable supports-weight weak stable wobbly sealed precious small large porous tall - property
              opened folded twisted modified disassembled plucked used wiggled pressed broken steadied - objstate)
  (:predicates
    ; --- actor
    (actor-at ?e - entity) (on-ground) (elevated) (standing-on ?o - physobj) (fallen)
    (free ?h - hand) (in-hand ?o - physobj ?h - hand) (holding ?o - physobj)
    (extended ?a - arm) (rotated ?h - hand)
    ; --- where things are
    (placed-at ?o - physobj ?e - entity) (on ?top - physobj ?bottom - physobj)
    (inside ?x - physobj ?c - physobj) (in-gap ?x - physobj ?g - physobj)
    (high ?o - physobj) (out-of-reach ?o - physobj) (part-of ?p - physobj ?w - physobj)
    ; --- results of actions
    (connected ?a - physobj ?b - physobj) (wrapped-around ?w - physobj ?o - physobj)
    (inserted ?i - physobj ?g - physobj) (hooked ?m - physobj ?t - physobj)
    (struck ?target - entity ?o - physobj) (dabbed ?o - physobj ?s - physobj)
    (poked ?t - physobj ?x - physobj)
    (dug-at ?e - entity) (walked) (achieved ?g - goal)
    ; --- object properties and simple object states
    (has-property ?o - physobj ?p - property) (in-state ?o - physobj ?s - objstate)
    )

  ; "?actor moves to the specified ?e (an object or a location)"
  (:action moveTo
    :parameters (?e - entity)
    :precondition (on-ground)
    :effect (and (forall (?x - entity) (when (actor-at ?x) (not (actor-at ?x))))
                 (actor-at ?e)))

  ; "?actor walks"
  (:action walk
    :parameters ()
    :precondition (on-ground)
    :effect (walked))

  ; "?actor climbs onto the top surface of ?o" - you fall off anything wobbly
  (:action climbOnObject
    :parameters (?o - physobj)
    :precondition (and (on-ground) (actor-at ?o) (has-property ?o supports-weight)
                       (not (high ?o)) (not (has-property ?o tall)) (not (out-of-reach ?o)))
    :effect (and (when (or (not (has-property ?o wobbly)) (in-state ?o steadied)) (and (standing-on ?o) (elevated) (not (on-ground))))
                 (when (and (has-property ?o wobbly) (not (in-state ?o steadied))) (fallen))))

  ; "?actor climbs down from ?o"
  (:action climbDown
    :parameters (?o - physobj)
    :precondition (standing-on ?o)
    :effect (and (not (standing-on ?o)) (not (elevated)) (on-ground)))

  ; "?actor lowers its arms, grabs ?o, raises its arms"
  (:action pickup
    :parameters (?o - physobj)
    :precondition (and (has-property ?o graspable) (not (holding ?o)) (not (out-of-reach ?o))
                       (or (free left-hand) (free right-hand))
                       (or (not (high ?o)) (elevated))
                       (forall (?w - physobj) (not (part-of ?o ?w)))
                       (or (actor-at ?o)
                           (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))
                           (exists (?b - physobj) (and (actor-at ?b) (on ?o ?b)))
                           (exists (?b - physobj ?e - entity)
                             (and (standing-on ?b) (placed-at ?b ?e) (placed-at ?o ?e)))))
    :effect (and (holding ?o)
                 (when (free left-hand) (and (in-hand ?o left-hand) (not (free left-hand))))
                 (when (and (not (free left-hand)) (free right-hand))
                       (and (in-hand ?o right-hand) (not (free right-hand))))
                 (forall (?e - entity) (when (placed-at ?o ?e) (not (placed-at ?o ?e))))
                 (forall (?b - physobj) (when (on ?o ?b) (not (on ?o ?b))))
                 (forall (?c - physobj) (when (inside ?o ?c) (not (inside ?o ?c))))))

  ; "?actor lowers its arms, releases ?o, raises its arms"
  (:action putdown
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and (not (holding ?o))
                 (forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))
                 (forall (?e - entity) (when (actor-at ?e) (placed-at ?o ?e)))))

  ; "?actor puts ?top on ?bottom, so long as the top of ?bottom is reachable"
  (:action putOn
    :parameters (?top - physobj ?bottom - physobj)
    :precondition (and (holding ?top) (actor-at ?bottom) (not (= ?top ?bottom))
                       (or (and (not (high ?bottom)) (not (has-property ?bottom tall))) (elevated)))
    :effect (and (on ?top ?bottom) (placed-at ?top ?bottom) (not (holding ?top))
                 (forall (?h - hand) (when (in-hand ?top ?h) (and (not (in-hand ?top ?h)) (free ?h))))))

  ; "?actor extends its ?a forward"
  (:action extendArm
    :parameters (?a - arm)
    :precondition (not (extended ?a))
    :effect (extended ?a))

  ; "?actor retracts its extended ?a back" - a hooked target comes with the tool
  (:action retractArm
    :parameters (?a - arm)
    :precondition (extended ?a)
    :effect (and (not (extended ?a))
                 (forall (?t - physobj ?x - physobj)
                   (when (and (hooked ?t ?x)
                              (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                         (and (not (hooked ?t ?x)) (not (out-of-reach ?x)) (not (high ?x)))))
                 (forall (?t - physobj ?x - physobj ?g - physobj)
                   (when (and (hooked ?t ?x) (in-gap ?x ?g)) (not (in-gap ?x ?g))))
                 (forall (?t - physobj ?x - physobj ?e - entity)
                   (when (and (hooked ?t ?x) (actor-at ?e)) (placed-at ?x ?e)))
                 (forall (?t - physobj ?g - physobj)
                   (when (inserted ?t ?g) (not (inserted ?t ?g))))))

  ; "?actor guides and slides ?i (or a tool assembly) into a gap in ?obstacle"
  (:action insertObjectIntoGap
    :parameters (?i - physobj ?obstacle - physobj)
    :precondition (and (has-property ?obstacle has-gap) (actor-at ?obstacle) (not (= ?i ?obstacle))
                       (or (holding ?i) (exists (?y - physobj) (and (holding ?y) (connected ?y ?i)))))
    :effect (inserted ?i ?obstacle))

  ; "?actor wraps or hooks ?mech around ?target"
  (:action hook
    :parameters (?mech - physobj ?target - physobj)
    :precondition (and (not (= ?mech ?target))
                       (or (holding ?mech) (exists (?y - physobj) (and (holding ?y) (connected ?y ?mech))))
                       (or (and (actor-at ?target) (not (high ?target)) (not (out-of-reach ?target)))
                           (exists (?g - physobj) (and (in-gap ?target ?g) (inserted ?mech ?g)))
                           (and (high ?target) (actor-at ?target) (has-property ?mech long) (has-property ?mech rigid))))
    :effect (hooked ?mech ?target))

  ; "?actor applies a sweeping motion with one arm" - a wielded tool sweeps things out of a gap
  ; or knocks down a high object it reaches
  (:action sweep
    :parameters (?a - arm)
    :precondition (extended ?a)
    :effect (and
      (forall (?t - physobj ?x - physobj ?g - physobj)
        (when (and (inserted ?t ?g) (in-gap ?x ?g)
                   (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
              (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
      (forall (?t - physobj ?x - physobj)
        (when (and (high ?x) (actor-at ?x) (has-property ?t long)
                   (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
              (and (not (high ?x)) (not (out-of-reach ?x)))))))

  ; "?actor fastens, ties, or joins two objects together"
  ; Needs something to join them with: one of the two is sticky, or a third object within reach is
  ; sticky (tape, glue) or flexible and long enough to tie with (string, cable).
  (:action connectTwoObjects
    :parameters (?a - physobj ?b - physobj)
    :precondition (and (not (= ?a ?b)) (holding ?a)
                       (or (holding ?b) (actor-at ?b)
                           (exists (?e - entity) (and (actor-at ?e) (placed-at ?b ?e))))
                       (or (has-property ?a sticky) (has-property ?b sticky)
                           (exists (?c - physobj)
                             (and (not (= ?c ?a)) (not (= ?c ?b))
                                  (or (has-property ?c sticky)
                                      (and (has-property ?c flexible) (has-property ?c long)))
                                  (or (holding ?c) (actor-at ?c)
                                      (exists (?e - entity) (and (actor-at ?e) (placed-at ?c ?e))))))))
    :effect (and (connected ?a ?b) (connected ?b ?a)))

  ; "?actor wraps ?w 360 degrees around ?o"
  (:action wrapAround
    :parameters (?w - physobj ?o - physobj)
    :precondition (and (not (= ?w ?o)) (holding ?w)
                       (or (holding ?o) (actor-at ?o)
                           (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (wrapped-around ?w ?o))

  ; "?actor disassembles ?o; it must be holding ?o or be at ?o"
  (:action takeApartObject
    :parameters (?o - physobj)
    :precondition (or (holding ?o) (actor-at ?o))
    :effect (and (in-state ?o disassembled)
                 (forall (?p - physobj) (when (part-of ?p ?o) (not (part-of ?p ?o))))
                 (forall (?p - physobj ?e - entity) (when (and (part-of ?p ?o) (actor-at ?e)) (placed-at ?p ?e)))))

  ; "?actor changes the material state or shape of ?o (bend, straighten, tear, crush, ...)"
  (:action modifyForm
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o modified))

  ; "?actor folds ?o in its hand"
  (:action fold
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o folded))

  ; "?actor twists ?o in its hand"
  (:action twist
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o twisted))

  ; "?actor rotates ?h 90 degrees"
  (:action rotate
    :parameters (?h - hand)
    :effect (and (when (rotated ?h) (not (rotated ?h)))
                 (when (not (rotated ?h)) (rotated ?h))))

  ; "?actor applies a small, precise oscillating movement to its hand"
  (:action wiggleHand
    :parameters ()
    :effect (forall (?o - physobj) (when (holding ?o) (in-state ?o wiggled))))

  ; "?actor plucks ?o" - detaches it from what it is part of
  (:action pluck
    :parameters (?o - physobj)
    :precondition (and (not (out-of-reach ?o)) (or (not (high ?o)) (elevated))
                       (exists (?w - physobj) (and (part-of ?o ?w) (actor-at ?w))))
    :effect (and (in-state ?o plucked)
                 (forall (?w - physobj) (when (part-of ?o ?w) (and (not (part-of ?o ?w)) (placed-at ?o ?w))))))

  ; "?actor dabs ?o in its hand onto ?s"
  (:action dab
    :parameters (?o - physobj ?s - physobj)
    :precondition (and (holding ?o) (not (= ?o ?s))
                       (or (actor-at ?s) (exists (?e - entity) (and (actor-at ?e) (placed-at ?s ?e)))))
    :effect (dabbed ?o ?s))

  ; "?actor squeezes or presses ?o with its hands"
  (:action press
    :parameters (?o - physobj)
    :precondition (or (holding ?o) (actor-at ?o) (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e))))
    :effect (in-state ?o pressed))

  ; "?actor pokes or stabs ?x with ?t in its hand"
  (:action poke
    :parameters (?t - physobj ?x - physobj)
    :precondition (and (holding ?t) (not (= ?t ?x))
                       (or (actor-at ?x) (holding ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))))
    :effect (poked ?t ?x))

  ; "?actor puts what is inside ?src in its hand into ?dst with a pouring motion"
  (:action pour
    :parameters (?src - physobj ?dst - physobj)
    :precondition (and (holding ?src) (not (= ?src ?dst))
                       (or (holding ?dst) (actor-at ?dst) (exists (?e - entity) (and (actor-at ?e) (placed-at ?dst ?e)))))
    :effect (forall (?x - physobj) (when (inside ?x ?src) (and (not (inside ?x ?src)) (inside ?x ?dst)))))

  ; "?actor throws what is in its hand up and forward, towards what it is at"
  (:action throw
    :parameters ()
    :precondition (exists (?o - physobj) (holding ?o))
    :effect (and (forall (?o - physobj) (when (holding ?o) (not (holding ?o))))
                 (forall (?o - physobj ?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))
                 (forall (?o - physobj ?e - entity) (when (and (holding ?o) (actor-at ?e)) (and (struck ?e ?o) (placed-at ?o ?e))))))

  ; "?actor opens ?o"
  (:action open
    :parameters (?o - physobj)
    :precondition (and (has-property ?o openable)
                       (or (holding ?o) (actor-at ?o) (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (in-state ?o opened))

  ; "?actor uses ?t in its conventional way"
  (:action useTool
    :parameters (?t - physobj)
    :precondition (holding ?t)
    :effect (in-state ?t used))

  ; "?actor digs the ground where it is"
  (:action dig
    :parameters ()
    :precondition (on-ground)
    :effect (forall (?e - entity) (when (actor-at ?e) (dug-at ?e)))))
