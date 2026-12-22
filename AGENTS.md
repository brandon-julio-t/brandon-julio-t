# Profile maintenance

## Contributions

- Keep the Open Source Highlights table in reverse chronological order, newest first, and update the
  contribution and project counts in the line above it whenever rows change. The contribution count
  equals the table's rows, or is a rounded floor such as `100+` that the rows meet;
  `scripts/check-contribution-count.sh` fails otherwise, so run it before every push.
- Keep the section order: What I Ship (short), Experience, then Open Source Highlights, so visitors
  reach the highlights after a quick read.
- Include completed contributions only. Omit open proposals until the work merges or ships; reports
  and proposed fixes resolved by upstream work may be credited with accurate attribution.
- Every issue or discussion Brandon filed that upstream resolved earns a row, and so does every PR
  of his whose code landed, whether GitHub shows it merged or it landed through a mirror, a
  cherry-pick or a co-authored commit. A closed proposal whose problem upstream resolved earns credit
  as a proposed fix. Leave out only reports he withdrew or upstream declined, duplicates of an
  earlier report, reports nobody could reproduce and problems already fixed before he reported
  them; name each in the sweep report. Brandon, 7 Dec 2026: "gh issue made by me, deserve credit, gh
  pr obviously credit".
- Decide credit from whose work landed, never from who opened or merged the PR or whom the squash
  commit names. Work also earns a row when someone else's PR carries Brandon's commit, code or test,
  names him as co-author, or thanks him for a report, reproduction or diagnosis, and when upstream
  fixed what his evidence on another person's issue showed. Compare the merged code with his branch
  before deciding: a squash merge can drop his name from code that is still his. A co-author line
  alone earns nothing when he took no part in that PR, as when a squash lists everyone whose commits
  came in from `main`. Brandon, 22 Dec 2026, after OpenClaw #230094 merged his unchanged commit and
  was filed as "Brandon isn't credited": "please do not undersell me anymore".
- Label the credit by how upstream fixed it. When the fix PR, its body or a review names or
  cross-references the report, write "Fixed upstream". When upstream fixed the same problem without
  linking the report, write "resolved upstream in" that fix, as the OpenCode #18488 row does, and
  keep the description from implying the report led to the fix.
- Verify completion from current upstream evidence before drafting an entry. An open, parked, draft,
  or approved PR alone is not a completed contribution; do not publish it with a proposed status.
- Compare the proposed code and tests with what shipped. When upstream uses the same approach,
  say what shipped from the proposal and how it helps users, including equivalent implementations
  and reused regression checks. Link the proposal and the upstream code. Credit merged commits
  and co-authorship according to Git history. When upstream takes a different approach, credit
  the report and describe the upstream fix.
- Verify dates from the linked sources. Use the merge date for merged work, the release date for
  work shipped without merging the submitted PR, and the confirmed transfer date for transferred
  projects. Use the latest completed contribution date when one row covers multiple contributions.
- Add contributions to the existing table. Preserve concise descriptions, source links, project
  icons, and accurate status labels. Use the same emphasis as the other rows.
- Write each description as a short, concrete story. Start with the observed problem or contribution
  and make its consequence clear, then explain the action and result in chronological order. Name
  who benefits and what becomes safer, easier, faster, or possible; briefly explain an unfamiliar
  project's purpose when readers need it to understand the benefit. Use familiar language and retain
  technical terms only when they explain what failed or changed. Omit implementation and validation
  details that readers can find in the linked sources.
- Keep each description to 1–2 sentences, about 35 words at most. The Status column already says
  who reported, fixed or merged, so spend the words on the problem and what changed for users.
- Vary openings to suit the evidence: lead with a failure users encountered, its trigger, the
  investigation, or the contribution. Avoid repeating the same lead-in across nearby entries.
- Ground impact in linked evidence. Explain the practical benefit of version or dependency changes
  instead of ending at "updated" or "fixed." Distinguish delivered outcomes from expected benefits;
  do not invent adoption, savings, prevented incidents, or vulnerability remediation.

## Delivery

- Keep upstream issue and PR evidence links in README entries for completed contributions. Do not
  put upstream issue or PR URLs, cross-repository references, or closing keywords in profile commit
  titles or bodies: GitHub can turn them into unwanted activity on upstream timelines. Describe the
  rationale in prose and point reviewers to the README evidence instead.
- Inspect the full commit message as well as the staged diff before publishing. Check contribution
  eligibility and unintended upstream references; removing a README entry later does not remove an
  existing timeline event.
- When a contribution is completed, closed, or superseded, apply the shared
  [upstream contribution cleanup](https://github.com/Farmio-io/farmio-service/blob/master/.agents/skills/upstream-contribution/SKILL.md)
  before handoff, without a separate cleanup request. Preserve useful unresolved work.
- Publish requested profile updates after verification without another approval request. The user
  authorizes the task-owned commits and pushes for profile maintenance. Explicit instructions such
  as `local only` or `do not push` take precedence.
- Work on `main` and push to `origin/main`. Preserve unrelated changes, run applicable document
  checks, and read back the published README to verify delivery.
- Follow the shared
  [writing guide](https://github.com/Farmio-io/farmio-service/blob/master/WRITING.md),
  [commit guidance](https://github.com/Farmio-io/farmio-service/blob/master/AGENTS.md#commit-messages),
  and applicable
  [release workflow](https://github.com/Farmio-io/farmio-service/blob/master/GO_PROD.md). Use a
  local owner checkout when available.

## Profile channels

- Keep the title, roles and dates the same on this README, the website (`personal-website-v4`), the
  CV (`curriculum-vitae`) and LinkedIn. The CV is the source of truth; LinkedIn may add detail.
- Read and update LinkedIn with the saved session in AWS Secrets Manager
  `personal/brandon/linkedin-session` (pass it to `agent-browser --state`). If LinkedIn asks to sign
  in, use the logins in `personal/brandon/logins`, feed them through `agent-browser batch` on stdin,
  approve the app prompt with "Remember this device" ticked, then save the new LinkedIn-only state
  back to the session secret. Only the devbox role can read these secrets; the personal fnox config
  at `~/.config/fnox/brandon.toml` maps them.
