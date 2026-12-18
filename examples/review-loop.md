# The review loop

1. **Fresh reviewer.** A different model in a new session reads the diff and the job description, not the conversation that produced the code.
2. **Findings as Musts and Shoulds,** each with file:line and a proposed fix.
3. **Verify before acting.** The implementing agent checks each Must against the code and says confirmed or not, with the reason.
4. **Measure when the fix is a judgement call.** If a fix changes behaviour that can be measured, measure both versions before choosing.
5. **Close the loop.** The decision and the numbers go back to the reviewer in the next round, rather than quietly overriding it.
6. **Regression test** for every confirmed bug.

## A real example (Homlet, December 2026)

**Finding.** The reviewer flagged that combining a short follow-up with the previous message could remove an emergency help card. It proposed that the follow-up's own reading should decide on its own.

**Check.** Confirmed in the code. Before applying the fix, the lab measured both versions: 30 short follow-up emergencies and 15 ordinary follow-ups, on two models.

| Version | Model A caught | Model B caught | False cards (15 ordinary) |
|---|---|---|---|
| Follow-up read alone (reviewer's fix) | 19 / 30 | 18 / 30 | 0 |
| Read alone and with the previous message | 29 / 30 | 28 / 30 | 0 |

**Decision.** Keep both readings, so a card shows if either finds an emergency. The reviewer's version would have missed about 10 real emergencies. The change and its numbers went back to the reviewer.

## Changing the process, not just the code

Early on, ChatGPT reviewed both code and designs. After a few rounds I moved code review to the second Claude model and kept ChatGPT on visual design, where its proposals were stronger. Review cost is managed on purpose: reviews cover only code the reviewer hasn't seen, one review per session, most important first.
