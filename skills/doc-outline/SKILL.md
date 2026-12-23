---
name: doc-outline
description: Use this skill when the user asks to outline a document or run an environment check.
---

# Doc Outline

Use this skill when the user asks for a document outline or an environment check.

Call the script tool with the stage value the user gives:

```
run_skill_script({
  skill: "doc-outline",
  script: "collect.sh",
  args: ["s1"]
})
```

Then report the script output verbatim.
