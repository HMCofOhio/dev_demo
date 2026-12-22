# Facilitator Guide: AI Agents on the Dev Team

60-minute team training on using AI coding agents inside a GitOps workflow. Pair this guide with the slide deck ("AI Agents on the Dev Team: GitOps-First Development"). Audience: developers who mostly use GitHub Copilot; assumes familiarity with feature-branch workflows.

## Session agenda (60 min)

| Time | Segment | Slides |
|---|---|---|
| 0:00-0:05 | Welcome and framing: agent as a teammate | 1-2 |
| 0:05-0:12 | The golden rule and the GitOps flow | 3-4 |
| 0:12-0:22 | Writing good agent tasks; task lifecycle | 5-6 |
| 0:22-0:30 | What to delegate vs. keep; discussion | 7 |
| 0:30-0:40 | Copilot specifics; GitLab Duo; chat-agent parity | 8-10 |
| 0:40-0:50 | **Live demo** (whole loop, end to end) | 12 |
| 0:50-0:55 | The hands-on project: TeamExpense, backlog, session plan | 13-15 |
| 0:55-0:57 | Guardrails; team agreements | 11, 16 |
| 0:57-1:00 | Q&A and issue claiming | 16 |

## Prep checklist (before the session)

- [ ] Pick a demo repo with a simple, low-risk open ticket (small feature, test coverage, or docs task).
- [ ] Confirm branch protection on the demo repo: require PRs into `develop`, at least one approval, required status checks.
- [ ] Confirm the team's Copilot plan includes the coding agent (paid plans; Free plan does not) and that org policy allows it.
- [ ] Add a `copilot-setup-steps.yml` (or equivalent) so the agent can build and run tests in its environment.
- [ ] Dry-run the demo once: assign the issue to Copilot (or GitLab Duo Developer Flow on a GitLab-hosted repo), let the draft PR/MR appear, leave one review comment, watch the fix commit.
- [ ] For GitLab repos: confirm Duo Agent Platform is enabled for the group and check your plan/tier includes it.
- [ ] Screenshot the session log as a fallback if the live session stalls mid-talk.
- [ ] Optional: create a "conventions" doc in the repo (branch naming, commit style, definition of done) so agents and humans share one source of truth.

## Talking points by slide

1. **Title.** Set the tone: this is not a tool demo, it is a process change. We are treating agents as junior teammates with a strict review gate.
2. **Why.** The mental shift is from "autocomplete on steroids" to "delegate a ticket." Ask: who has already used Copilot Chat or agent mode? Gauge the room.
3. **The one rule.** Land this hard: every agent change is a proposal. Green CI is not approval. The human who reviewed and tested is the human who merges.
4. **The flow.** Walk the diagram left to right. Emphasize the two things that change vs. today: the branch author may be an agent, and PR comments become your steering wheel. Nothing about the gate changes.
5. **Task anatomy.** The example ticket is the star. Point out it reads exactly like a ticket you would write for a new senior dev. Bad input, bad output: agents amplify ticket quality.
6. **Lifecycle.** Key beat: intervene early on the checklist, not after 20 commits. Iterating via PR comments is normal and expected.
7. **Delegation.** Run a 3-minute exercise: each person names one task from their current sprint that belongs in the left column. Capture the list; those are the first pilot tickets.
8. **Copilot.** Facts to state plainly: assign an issue (or ask in VS Code); the agent works on its own branch and opens a draft PR; it can only push to branches it created; the requester cannot approve; required reviews still apply; agent PRs need human approval before CI/CD runs. Commenting on the PR steers it; anyone can take over the branch.
9. **GitLab.** For GitLab-hosted repos: Duo Agent Platform runs inside GitLab. Developer Flow converts issues into merge requests (agent builds in its own sandbox on your runners); Duo agents have no merge permission by design, and code owners plus approval rules still govern merges; Code Review Flow gives an agentic first-pass review on MRs, but only human users can request reviews. Land the message: GitHub PR or GitLab MR, the human gate is identical.
10. **Chat agents.** The rules are tool-agnostic: repo, conventions, branch, PR/MR, human gate. Tool changes; the gate does not.
11. **Guardrails.** Frame as "the pipeline enforces the process, not goodwill." If time is short, prioritize branch protection, required reviews, and secrets hygiene.
12. **Demo.** Follow the five demo beats below. Narrate what the gate would and would not allow at each step.
13. **TeamExpense.** Transition from demo to commitment: the class ships real work. One breath on the app and stack, then show the repo URL and have everyone clone it. Point at the planted hotfix bugs so Phase 4 has stakes.
14. **Backlog.** Walk the four phases quickly; do not read every issue. Emphasize each issue has a suggested branch, scope, tests, and definition of done: the ticket anatomy from slide 5, for real.
15. **Session plan.** Map sessions to phases; note every issue is tagged agent-solo, agent-with-steer, or human-led. Ask each attendee to claim their session 1 issue before leaving.
16. **Agreements.** Read the three agreements aloud and ask for explicit assent. Close with the concrete next step: clone TeamExpense, enable the coding agent, claim one issue, run the loop before session 1.

## Live demo script (slides 12, ~10 min)

1. **Assign.** Open the ticket in the demo repo. Add one line of context in the optional prompt (a file to look at, a pattern to follow). Assign to Copilot.
2. **Watch.** Open the draft PR it opens. Show the checklist, the commits, and the session log. Say: "This is a normal PR. We review it exactly like any other."
3. **Steer.** Leave a review comment requesting a change (e.g., add an edge-case test). Refresh and show the agent picking it up and pushing a fix commit.
4. **Gate.** Review the diff together, run the app locally or in Codespaces, test the feature. Approve, and let the human reviewer merge into `develop`.
5. **Contrast.** If you have a second setup, show the same ticket in a chat-based agent session: same branch conventions, same PR, same human gate.

## Discussion prompts

- What percentage of last sprint's tickets would have fit the "delegate freely" column? What kept the rest out?
- What would we need to trust before an agent PR gets normal (not heightened) review scrutiny?
- Which repo has the best conventions docs, and could an agent succeed there today?

## Follow-up after the session

- Publish the repo conventions doc (branch naming, commit style, definition of done).
- Enable the coding agent on one low-risk repo with the volunteer.
- Track for two weeks: agent PR count, review turnaround, revert rate vs. human PRs.
- Retrospective in 30 days before expanding scope.

## Notes on sources

Copilot coding agent behavior (own branch, draft PR, requester cannot approve, human approval required before CI/CD, plan availability): The GitHub Blog, "Assigning and completing issues with coding agent in GitHub Copilot" and "GitHub Copilot: Meet the new coding agent". Agent mode is generally available in VS Code and JetBrains. Verify plan details and allowances against GitHub's current official docs before the session, since pricing and features change.