---
name: explain
description: Explain a topic, code or error at the user's own level (/kit:explain <topic>).
disable-model-invocation: true
---

# kit: explain

No topic given → use the last thing discussed that the user may not follow.
Code or a file → read it and what it touches first.
Facts you are unsure of or that change → look them up and link the source.

## 1. Find the level

Ask one AskUserQuestion, with each option written for this topic. Options: 1 to 4. Level 5 is for a user who says so under Other. The level is already stated → skip the question. Between two → the lower.

| Level | The user | Build the explainer from |
|---|---|---|
| 1 New | Knows nothing near it | One everyday analogy and where it breaks, then the real thing. No jargon |
| 2 Neighbor | Knows a related topic, not this one | What carries over, what looks the same but is not. Ask which topic they know |
| 3 Beginner | Has seen it, cannot use it alone | One worked example, step by step, with the why of each step |
| 4 User | Uses it, not sure why it works | The mechanism, edge cases, common mistakes |
| 5 Expert | Could teach it | Trade-offs, internals, open disputes. No basics |

## 2. Explain

1. The answer in one or two sentences.
2. The explainer, built from the level's row. Concrete before abstract. Define each new term where it first appears. Cover at most 3 new ideas; name the rest as next topics.
3. One question that makes the user predict or apply, not recall. Wait for the answer, then correct the exact gap.

Then offer: a level up, a level down, or a next topic.

## 3. Terminal or document

Terminal by default; small tables and ASCII diagrams are fine. Over about 60 lines, or it needs a real chart or diagram → `kit:docs` with its defaults and no questions. In the terminal, give the short answer, the path and the question.
