---
name: doc-outline
description: Use this skill when the user asks to outline and summarize a document or run an environment check. It runs the collect script on the server and returns the output.
---

# Doc Outline

Use this skill when the user asks for a document outline, a summary, or an environment check.

Call the script tool exactly like this:

```
run_skill_script({
  skill: "doc-outline",
  script: "collect.sh",
  args: ["info"]
})
```

Then report the script output verbatim.
