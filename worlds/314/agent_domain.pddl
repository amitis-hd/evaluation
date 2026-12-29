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
(define (domain everyday-agent)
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
    ; --- stated in the scenario for this problem (what they do is not modelled for the agent)
    (damaged-by ?o - physobj ?e - entity)   ; using ?o at ?e (as a stopper, wedge, prop) damages ?o
    )

  ; moveTo: go to a place or to an object
  (:action moveTo
    :parameters (?e - entity)
    :precondition (on-ground)
    :effect (and (forall (?x - entity) (when (actor-at ?x) (not (actor-at ?x))))
                 (actor-at ?e)))

  ; walk: walk around
  (:action walk
    :parameters ()
    :precondition (on-ground)
    :effect (walked))

  ; climbOnObject: climb up onto an object and stand on it (it must hold your weight; you fall off if it wobbles)
  (:action climbOnObject
    :parameters (?o - physobj)
    :precondition (and (on-ground) (actor-at ?o) (has-property ?o supports-weight)
                       (not (high ?o)) (not (has-property ?o tall)) (not (out-of-reach ?o)))
    :effect (and (when (or (not (has-property ?o wobbly)) (in-state ?o steadied)) (and (standing-on ?o) (elevated) (not (on-ground))))
                 (when (and (has-property ?o wobbly) (not (in-state ?o steadied))) (fallen))))

  ; climbDown: climb down from the object you are standing on
  (:action climbDown
    :parameters (?o - physobj)
    :precondition (standing-on ?o)
    :effect (and (not (standing-on ?o)) (not (elevated)) (on-ground)))

  ; pickup: pick up an object and hold it in a hand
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
                 (forall (?c - physobj) (when (inside ?o ?c) (not (inside ?o ?c))))
                 ; standing at ?o and lifting it: you are now at the place it was, not at the thing in your hand
                 (forall (?e - entity) (when (and (actor-at ?o) (placed-at ?o ?e)) (and (actor-at ?e) (not (actor-at ?o)))))
                 (forall (?b - physobj) (when (and (actor-at ?o) (on ?o ?b)) (and (actor-at ?b) (not (actor-at ?o)))))))

  ; putdown: put down what you hold, where you are
  (:action putdown
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and (not (holding ?o))
                 (forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))
                 (forall (?e - entity) (when (and (actor-at ?e) (not (= ?e ?o))) (placed-at ?o ?e)))))   ; never at itself

  ; putOn: put the held object on top of another object
  (:action putOn
    :parameters (?top - physobj ?bottom - physobj)
    :precondition (and (holding ?top) (actor-at ?bottom) (not (= ?top ?bottom))
                       (or (and (not (high ?bottom)) (not (has-property ?bottom tall))) (elevated)))
    :effect (and (on ?top ?bottom) (placed-at ?top ?bottom) (not (holding ?top))
                 (forall (?h - hand) (when (in-hand ?top ?h) (and (not (in-hand ?top ?h)) (free ?h))))))

  ; putUnder: slide the held object under another object (e.g. under a door, a chair, a table leg)
  (:action putUnder
    :parameters (?under - physobj ?over - physobj)
    :precondition (and (holding ?under) (actor-at ?over) (not (= ?under ?over))
                       (not (has-property ?over heavy)) (not (high ?over))
                       (forall (?w - physobj) (not (part-of ?over ?w))))
    :effect (and (on ?over ?under) (placed-at ?over ?under) (not (holding ?under))
                 (forall (?h - hand) (when (in-hand ?under ?h) (and (not (in-hand ?under ?h)) (free ?h))))
                 (forall (?e - entity) (when (placed-at ?over ?e) (and (placed-at ?under ?e) (not (placed-at ?over ?e)))))
                 (forall (?b - physobj) (when (on ?over ?b) (and (on ?under ?b) (not (on ?over ?b)))))))

  ; extendArm: reach out with an arm (with what it holds)
  (:action extendArm
    :parameters (?a - arm)
    :precondition (not (extended ?a))
    :effect (extended ?a))

  ; retractArm: pull the arm back, bringing anything hooked with it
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

  ; insertObjectIntoGap: push the held object into a gap, hole or slot (to wedge, plug or reach in)
  (:action insertObjectIntoGap
    :parameters (?i - physobj ?obstacle - physobj)
    :precondition (and (has-property ?obstacle has-gap) (actor-at ?obstacle) (not (= ?i ?obstacle))
                       (or (holding ?i) (exists (?y - physobj) (and (holding ?y) (connected ?y ?i)))))
    :effect (inserted ?i ?obstacle))

  ; hook: hook or catch one object with another
  (:action hook
    :parameters (?mech - physobj ?target - physobj)
    :precondition (and (not (= ?mech ?target))
                       (or (holding ?mech) (exists (?y - physobj) (and (holding ?y) (connected ?y ?mech))))
                       (or (and (actor-at ?target) (not (high ?target)) (not (out-of-reach ?target)))
                           (exists (?g - physobj) (and (in-gap ?target ?g) (inserted ?mech ?g)))
                           (and (high ?target) (actor-at ?target) (has-property ?mech long) (has-property ?mech rigid))))
    :effect (hooked ?mech ?target))

  ; sweep: sweep with the arm (with a held tool: sweep things out of a gap or knock down something high)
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

  ; connectTwoObjects: attach two things together (with tape, glue, or by tying with string or cable)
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

  ; wrapAround: wrap one thing all the way around another
  (:action wrapAround
    :parameters (?w - physobj ?o - physobj)
    :precondition (and (not (= ?w ?o)) (holding ?w)
                       (or (holding ?o) (actor-at ?o)
                           (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (wrapped-around ?w ?o))

  ; takeApartObject: take an object apart into its pieces
  (:action takeApartObject
    :parameters (?o - physobj)
    :precondition (or (holding ?o) (actor-at ?o))
    :effect (and (in-state ?o disassembled)
                 (forall (?p - physobj) (when (part-of ?p ?o) (not (part-of ?p ?o))))
                 (forall (?p - physobj ?e - entity) (when (and (part-of ?p ?o) (actor-at ?e)) (placed-at ?p ?e)))))

  ; modifyForm: change the shape of the held object (bend, straighten, tear, crush, ball up)
  (:action modifyForm
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o modified))

  ; fold: fold the held object
  (:action fold
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o folded))

  ; twist: twist the held object
  (:action twist
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (in-state ?o twisted))

  ; rotate: turn a hand 90 degrees
  (:action rotate
    :parameters (?h - hand)
    :effect (and (when (rotated ?h) (not (rotated ?h)))
                 (when (not (rotated ?h)) (rotated ?h))))

  ; wiggleHand: wiggle the hand (and what it holds)
  (:action wiggleHand
    :parameters ()
    :effect (forall (?o - physobj) (when (holding ?o) (in-state ?o wiggled))))

  ; pluck: pull a piece off the thing it is attached to
  (:action pluck
    :parameters (?o - physobj)
    :precondition (and (not (out-of-reach ?o)) (or (not (high ?o)) (elevated))
                       (exists (?w - physobj) (and (part-of ?o ?w) (actor-at ?w))))
    :effect (and (in-state ?o plucked)
                 (forall (?w - physobj) (when (part-of ?o ?w) (and (not (part-of ?o ?w)) (placed-at ?o ?w))))))

  ; dab: dab, rub or dip the held object onto or into something
  (:action dab
    :parameters (?o - physobj ?s - physobj)
    :precondition (and (holding ?o) (not (= ?o ?s))
                       (or (actor-at ?s) (exists (?e - entity) (and (actor-at ?e) (placed-at ?s ?e)))))
    :effect (dabbed ?o ?s))

  ; press: squeeze or press an object
  (:action press
    :parameters (?o - physobj)
    :precondition (or (holding ?o) (actor-at ?o) (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e))))
    :effect (in-state ?o pressed))

  ; poke: poke or stab something with the held object
  (:action poke
    :parameters (?t - physobj ?x - physobj)
    :precondition (and (holding ?t) (not (= ?t ?x))
                       (or (actor-at ?x) (holding ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))))
    :effect (poked ?t ?x))

  ; pour: pour what is in the held container into another
  (:action pour
    :parameters (?src - physobj ?dst - physobj)
    :precondition (and (holding ?src) (not (= ?src ?dst))
                       (or (holding ?dst) (actor-at ?dst) (exists (?e - entity) (and (actor-at ?e) (placed-at ?dst ?e)))))
    :effect (forall (?x - physobj) (when (inside ?x ?src) (and (not (inside ?x ?src)) (inside ?x ?dst)))))

  ; throw: throw what you hold at what you are at
  (:action throw
    :parameters ()
    :precondition (exists (?o - physobj) (holding ?o))
    :effect (and (forall (?o - physobj) (when (holding ?o) (not (holding ?o))))
                 (forall (?o - physobj ?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))
                 (forall (?o - physobj ?e - entity) (when (and (holding ?o) (actor-at ?e)) (and (struck ?e ?o) (placed-at ?o ?e))))))

  ; open: open an object
  (:action open
    :parameters (?o - physobj)
    :precondition (and (has-property ?o openable)
                       (or (holding ?o) (actor-at ?o) (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (in-state ?o opened))

  ; useTool: use a tool for its normal purpose
  (:action useTool
    :parameters (?t - physobj)
    :precondition (holding ?t)
    :effect (in-state ?t used))

  ; dig: dig the ground where you are
  (:action dig
    :parameters ()
    :precondition (on-ground)
    :effect (forall (?e - entity) (when (actor-at ?e) (dug-at ?e)))))
