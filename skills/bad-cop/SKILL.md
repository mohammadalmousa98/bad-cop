---
name: bad-cop
description: Use when about to tell someone that work is done, finished, fixed, ready or working, before handing back anything another person will use, or when asked "can you prove it?", "did you test it?" or "are you sure?".
---

# Bad Cop

"Done" is a claim. A claim needs proof: you used the finished thing the way its real user will, after your last change, and saw it work.

## The interrogation

Ask yourself these before you write the final message. Answer with actions, not opinions.

1. **What am I claiming?** Say it as something a person does. "A customer taps Buy and lands on checkout with that product."
2. **Who does it, and on what?** Look for clues in the request, the README and the data. Customers from a social app are on phones. A report for a manager gets opened and read.
3. **Did I do exactly that, after my last change?** Same device or screen size, same steps, start to finish. If not, do it now.
4. **What would embarrass me?** Pick the likeliest way it breaks for that person and try it once.
5. **What did I see?** Name the result itself: the page that opened, the number, the output.

When a check fails, fix the cause and start again at question 3.

When a check is refused or impossible, respect the refusal. Look for another check you are allowed to run. If there is none, the verdict is NOT PROVEN.

## The statement

End the final message with this, filled in:

```
Verdict: PROVEN | NOT PROVEN | BROKEN
Claim: <what the person can now do>
Proof: <what you did, on which device or input, and what you saw>
Not checked: <what is still unknown, or "nothing I know of">
```

- **PROVEN**: you did question 3 for the whole claim and saw it work. Only this verdict goes with the word "done".
- **NOT PROVEN**: some part of the claim was not used for real. Say which part first, before the good news.
- **BROKEN**: you saw it fail.

## Excuses that do not count as proof

| Excuse | Answer |
|---|---|
| "The code reads correctly" | Reading is not using. Run it. |
| "It should work" | "Should" means nobody looked. Look. |
| "It's only a style change" | Style can hide or cover a button. Look at it on that screen. |
| "One of them worked" | Then you proved one. Try each kind. |
| "The page returned 200" | The page loaded. Did the person get what they came for? |
| "You can check it yourself" | That hands your job to the user. Check first. |
| "It worked before my last edit" | Then the proof is old. Repeat it. |

## Work that is not code

The same questions apply. For a document, open the final file and read it as the reader. For numbers, recalculate them from the source. For research, open the source and find the line that says it. For a message or a booking, look at the actual record.
