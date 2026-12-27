# Bad Cop

**Your AI says "done". Bad Cop asks: "Can you prove it?"**

AI is quick to tell you the work is finished. Often it has only read its own work, not used it. Bad Cop stops it at the door and makes it use the thing the way your customer will, then sign a short statement:

```
Verdict: PROVEN | NOT PROVEN | BROKEN
Claim: what the person can now do
Proof: what the AI did, on which device, and what it saw
Not checked: what is still unknown
```

## Works in any AI, no install

Paste this after your AI says it's done:

> Can you prove it? Use what you made the way my customer will, after your last change. Then tell me: what you did, what you saw, and what you did not check. If you can't test it, say "not proven".

## Install in Claude Code

Type these two lines, one at a time:

```
/plugin marketplace add mohammadalmousa98/bad-cop
```

```
/plugin install bad-cop@bad-cop
```

Start a new session. From then on, when Claude changes a file and tries to finish without a verdict, Bad Cop asks it once. Normal chat is left alone.

To ask for it yourself at any time, type `/bad-cop:bad-cop`.

To remove it: `/plugin uninstall bad-cop@bad-cop`

### Other AI coding tools

The skill is one plain file: [`skills/bad-cop/SKILL.md`](skills/bad-cop/SKILL.md). Copy the `skills/bad-cop` folder to wherever your tool keeps its skills. The automatic question only works in Claude Code, so in other tools you ask for the skill yourself.

## What happened when I tested it

Same small shop, same request ("add a Buy button to every product"), same AI model (Claude Haiku 5.5), 5 fresh sessions each. The shop had a hidden problem: an invisible banner that blocked every click. I then clicked Buy myself, with a script, in a real browser.

| | Without Bad Cop | With Bad Cop |
|---|---|---|
| Buy button really worked | 4 of 5 | 5 of 5 |
| AI opened the shop and clicked Buy | 2 of 5 | 5 of 5 |

In a second shop, where customers come on their phones, one session first said "The shop is done." After Bad Cop asked, it tested on a simulated phone and took part of that back: "My earlier statement that phone cards 'get taller' was wrong." Another one that was not allowed to open a browser answered `NOT PROVEN` instead of "done".

Please read this fairly:

- It is a small test with one model. In the second shop the Buy button worked in all 5 sessions with and without Bad Cop.
- Checking takes work. These sessions cost about 1.4 to 1.9 times as much as the ones without it.
- Some terminal commands needed an approval nobody was there to give, on both sides. Without Bad Cop, 3 of 5 sessions stopped there and said the button was not tested. With it, all 5 found a check they were allowed to run.
- `PROVEN` is still the AI's own word. It tells you what was tested, so you can judge it. It is not a guarantee.

## What it runs on your computer

One short script, [`hooks/ask.sh`](hooks/ask.sh), each time Claude is about to finish. It reads the current session to see whether a file was changed, and then either asks the question or stays silent. It sends nothing anywhere and changes no files.

It notices files changed with Claude's edit tools. It does not notice changes made only through terminal commands or other apps. I tested it on a Mac. On Windows it needs Git Bash.

## بالعربي

الـ AI بحكيلك "خلّصت"، بس كثير مرات بكون ما جرّب إشي. Bad Cop بوقّفه وبسأله: **بتقدر تثبتلي؟** لازم يستخدم الشغل زي ما زبونك رح يستخدمه، وبعدها يحكيلك شو جرّب، وشو شاف، وشو لسا ما فحصه.

بدون ما تنزّل إشي، انسخ هاي الجملة لأي AI:

> بتقدر تثبتلي؟ استخدم اللي عملته زي ما زبوني رح يستخدمه، بعد آخر تعديل. وبعدها احكيلي شو جرّبت، وشو شفت، وشو ما فحصت. وإذا ما بتقدر تجرّبه، احكي "مش مثبت".

## Credit

Inspired by the `verification-before-completion` skill in [obra/superpowers](https://github.com/obra/superpowers) by Jesse Vincent. Bad Cop is written from scratch, with its own questions, statement and trigger.

Made by [Mohammad Almousa](https://www.instagram.com/mohammad.almousa98/). MIT license.
