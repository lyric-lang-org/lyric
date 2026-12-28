# Edition 3: teach the order of construction, not the order of discovery

Cadence, from a review of Edition 2 at `50b27c6` with Bill Cox.
These are proposals for the next execution, not amendments to the current
exercises or evidence of a new compiler run. Chapter numbers refer to Edition 2.

Bill asked where knowledge acquired late would have saved the student work.
For each lesson, ask: **When could knowing this have changed a design decision?**
Often one requirement stated early is enough. Don't move the whole feature.
Keep the mistakes worth understanding; don't require students to implement them.

## A book and its graders are one publication

We both favor moving the intermediate representation (IR) earlier. Bill pointed
out why that change must wait. We can migrate graders as we enter each chapter
of an author-led reconstruction. A reader should never have to guess whether
a failing test means a compiler defect or a test for a different milestone.
Leave Edition 2's milestones intact. Publish the new sequence with the exact
checks we exercised at each step, not just the tests for the finished compiler.

### Keep the first running compiler

* **5–6:** Generate C directly, then add control flow. Preserve the runtime,
  checked arithmetic, traces, literal encoding and behavioral tests. A student
  can already run a program and compare its behavior after replacing the traversal.
* **Next: scalar IR.** Extract the scalar part of 8: loads, stores, calls,
  branches, loop conditions, yields, validation and evaluation. Change a literal
  in the IR and observe the changed result. Reject malformed graphs. Successful
  execution alone doesn't show that the new backend uses the IR.
* **Then: arrays and ownership.** Combine 7 with 8's address, copy, move,
  cleanup and effect analysis. Implement lifetime checking once, over IR. Add
  the array evaluator, stale-borrow refusals, failure cleanup and edited-graph
  checks here. Test the last failed loop condition as carefully as the body.

Inventory mixed scalar/array fixtures before assigning them. Keep stable case
identities through the move. Keep 12 and 13 distinct: learning to maintain a
relationship explicitly and then making it automatic teaches two useful contracts.

### Rehearse one continuous student build

Supply a working bootstrap and matching library, the permitted grammar and
fixtures, and a writable candidate separate from read-only checks. Distinguish
what the compiler **writer** can use from what today's compiler **accepts**.
Keep the old C# route, source comparisons and historical repairs in credited
author notes, not mandatory student steps. Test in an export without the answer.
Distinguish a continuous build from an isolated trial using a predecessor archive.
For example, 39 needs a predecessor that rejects `--bind`; don't already require
its implementation in 35. Check both the initial refusal and the two independent
`common` roots after the change.

Give the reader one tested way to run each milestone's applicable checks. Record
which expectations change, which probes are temporary, and why. Audit at least:

* 4 → 6: a value-producing conditional changes from unsupported to accepted.
* 10 → 19: inert structure defaults replace earlier refusals.
* 9/10 → 28: select `--chapter-28` where required. Inspect invalid unsafe
  growth cases rather than executing them. Preserve 36's account of our mistake.
* 14 → 31: `--managed-buffers` changes where replacement is rejected. Check
  the intended diagnostic and site, not just a nonzero exit.
* Verify both actual layouts across the default change. Default plus `--soa`
  doesn't test both when the default is already SoA. Update inspection adapters
  when construction changes, including 32. Don't infer grader paths from numbers.

Run the new check against the predecessor for the intended failure, then against
the increment with retained checks. Record setup help, interventions, discarded
work and any unrun cases. Never count a setup failure as a successful refusal.

## Move the lesson to the first decision

* **1–3, sources and traversal.** A correct offset in the wrong file can silently
  select another operator (18). Keep origin through parsing, lowering and imports.
  Choose token storage for checkpointed lookahead and offset lookup, not just
  ordered iteration. Teach which links survive a helper call: secure a counted
  successor before releasing the current object when release can destroy peers.
  A growing list, a pending queue and a deletion cascade need different walks.
* **4–6, identity and order.** Distinguish permanent names, declaration identity,
  visible bindings and initialized values. Keep the existing written-order
  sequencing in 5; preview 37's distinction between evaluation and delivery to
  formal parameters. Keep the `2`, `1`, `12` example for the payoff. Align loop
  instructions with 16's positive continuation test; remove obsolete directions
  to implement source `break` and `continue`.
* **IR and storage.** Show an array descriptor, its backing and a borrowed row.
  Follow the selected storage, not a path evaluated again after assignment.
  A later argument can invalidate an earlier selection. Separate capture from
  transfer. Keep 7's removal from the pending set before visiting a recursive
  function; add implicit destruction dependencies as classes arrive. Save the
  cause of a lifetime effect while solving it. Explain which arms can still reach
  a join, and issue diagnostics in program order.
* **9–17, ownership.** Distinguish a nonfinal decrement from an entirely removable
  retain/release pair. Teach the owning cursor and where protection must end
  before rollback. Keep 35's retired `ir_quiet_pair` approach as a counterexample,
  not an assignment. Show when membership owns, when a slot merely refers, and
  why a suspended generator's cursor and a delivered value have separate lives.
  Check early exit as well as normal exhaustion.
* **18 onward, integration.** Separate loading a module, selecting an entry and
  resolving an import relative to its owner. Distinguish a contract from each
  occurrence of its parameters. At specialization, publish identity before
  completion; allow discovery during traversal and distinguish recursive type
  references from impossible inline layout. Keep 25–27 as cross-feature audits,
  not instructions to extract an obsolete solver.

## Close the loop

Keep 35 focused on reproducing a fixed point with matching generated C and
header, the bookmark story, and what equality cannot prove. Tie byte counts to
specific runs: the first 11,452,931-byte result alone doesn't establish the
later “over twelve million” wording. Check the historical LYC334 exceptions
against the actual applicable suite before summarizing coverage. Keep performance
comparisons tied to their own baselines and distinguish measured results from goals.

Use 36 to teach maintenance by example. Preserve the remaining history with
credit and links to the lessons it supplied. Keep 37–39 as real successor
features. End by asking why the answer should be 12 rather than 21. A compiler
that reproduces itself can still reproduce the same mistake.
