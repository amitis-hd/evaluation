"""Observation framework (Python port of the DIARC LLM planning, monitoring and recovery framework).

Modules:
  llm_manager  the only place the LLM is called: templates, JSON, retries with feedback
  model        the robot's PDDL model, its belief, edits with undo
  plan_tools   the functions a plan is built with, called from the LLM's JSON
  steps        plan steps, and reading actions and expected facts
  memory       lessons, observations, recoveries, and the tree of model hypotheses (worlds)
  monitor      tests of effects no observation shows
  recovery     failure reports and the recovery tools
  session      affordances (once), the plan / run / compare / recover loop
The entry point for the benchmark is frameworks/observing.py.
"""
