# observing: the framework, ported to the benchmark

A Python port of the DIARC planning, monitoring and recovery framework. It runs in the benchmark like
`frameworks/doremi.py` and `frameworks/reflect.py`. It keeps the framework itself (goal sessions, the
recovery manager and its tools, working memory, the LLM manager and its prompts) and drops the DIARC integration
(ASL, the goal manager and the TRADE services) and the classical planner.

## Running it

```bash
pip install openai
```

```bash
export OPENAI_API_KEY=dummy OPENAI_BASE_URL=http://<vllm host>:8000/v1
```

```bash
python run.py --worlds worlds --framework-model Qwen/Qwen3-32B --framework frameworks/observing.py --framework frameworks/doremi.py --framework frameworks/reflect.py
```

Tests that need no LLM:

```bash
python -m observing.tests.test_observing
```

`observing/tests/fake_llm.py` is a scripted LLM for trying out paths without a model.

## The flow

```
PDDL domain + problem                      (no natural-language problem)
  1. describe affordances                  once per problem: every object and location
  2. plan in plain language      <-------+ each step: what to do, what should be seen after it
  3. JSON calls -> functions             | wrong call: fixed alone. Nothing fits a step: back to 2
  4. run the next step                   |
  5. compare with what was expected      | as expected: next step
  6. plan finished: does the goal hold?  | yes: done
  7. learn and recover           --------+
```

Step 3 uses no tool-calling API. The LLM answers with JSON such as
`{"tool": "act", "args": {"step": 1, "action": "pickup", "objects": ["cup"], "expect": {"(holding cup)": true}}}`
and `plan_tools.PlanTools` calls its method of that name: `act`, `reach_state`, `look`, `continue_planning`,
`cannot_express`, `submit_plan`. Recovery works the same way with its own tools: `editModel`, `revertEdits`,
`updateBelief`, `look`, `lesson`, `replan`, `giveUp`.

When a check finds a problem, it goes back to the LLM to correct, and the rest of the plan is kept:
1. The wrong calls are asked for again with what is wrong (`call_attempts` answers in all).
2. If that does not work out, the plan in words goes back with the problem and "keep the idea, correct only this".
3. Only a plan whose every action was already tried from the same state (main goal only) needs a different idea.

Must be corrected: an unknown action or object, a wrong type, a step that can never run, a step of the plan without a call.
An action that does not seem possible at its place is sent back until it is fixed or the LLM insists on it
(`"keep": true`: an earlier action may have effects the domain does not list); on the last answer it is accepted and tried.
An object the plan in words never names is questioned once, and accepted if the LLM keeps it. Putting away something the robot holds is never questioned.

## The prompts

| prompt | file | where it runs |
|---|---|---|
| Creative Reasoning, the description part | `describe_objects.txt` | step 1, once. Its reasoning order (conventional, search, makeshift) is in the Planning prompt. |
| Planning | `draft_plan.txt` | step 2 |
| Function calls | `make_tool_calls.txt` | step 3 |
| Effect Validation | `design_test.txt` | step 5, for effects the plan marks HIDDEN |
| Observational Learning | `learn_from_mismatch.txt` | step 5, when something differs. NO REPLAN NEEDED lets the plan go on. |
| Goal Verification | `verify_goal.txt` | step 6, when the goal does not hold |
| Failure Diagnosis | `diagnose_failure.txt` | step 7, for an action that ran and failed |
| Recovery | `choose_tools.txt`, `tool_input.txt`, `ask_object.txt` | step 7 |

## Details

- Before a step runs, unknown facts in its preconditions are observed (a call, not a step). A step known not to be able
  to run is not executed; it is skipped if what it would do already holds, and otherwise goes to recovery.
- Where the plan expects something else than the domain says about a fact the domain models, the domain's value is
  checked. For other facts, such as `(achieved ...)`, the plan's value is.
- The main goal is replanned until the budget is spent (`root_until_budget`), or after `goal_recoveries` recoveries in a
  row that did nothing in the world. `Unsolvable` is claimed only when recovery chooses `giveUp`.
- The settings are in `DEFAULTS` in `session.py`. The event log is in `framework_stats["events"]` of each trace.

## Small context windows

Every prompt is made to fit the model's context window, input and output together (`compact.py`, `LLMManager.fit`):
- The domain is sent whole, in about three quarters of the tokens: conditions that many actions repeat are defined once
  (`:derived`), and the notes at its top say how to read the shorthand. It is built from the domain file, so edits to
  that file need no change here.
- The state is given once per prompt, as the PDDL problem, with the facts observed to be false grouped next to it.
- Lessons that say the same are kept once, with how often they were seen. Attempts, lessons, events and diagnoses have a
  maximum length.
- If a prompt is still too long, its lists (descriptions, lessons, attempts, notes, report) share the room that is left:
  every entry gets shorter, and only then are the oldest attempts and lessons left out. The domain, the state, the goal
  and the instructions are never cut, and no object or place is ever left out. These rules look only at length and age.

| environment variable | default | |
|---|---|---|
| `OBSERVING_CONTEXT_TOKENS` | 8192 | the model's limit, input and output together |
| `OBSERVING_ANSWER_TOKENS` | 2000 | kept free for the answer; raise it for a model that thinks before it answers |

`framework_stats` has `prompt_max_tokens` (the longest prompt of each kind, estimated) and `prompts_shortened`; the event log
has a `[PROMPT SHORTENED]` line whenever a list was cut. If the model still says a prompt is too long, it is asked again
with a shorter one.
