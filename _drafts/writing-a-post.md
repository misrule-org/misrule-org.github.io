---
title: "Writing a post"
lede: "A draft that shows what a post can hold. It is never published; copy it to start a real one."
author: "Your name"
---

A post is a Markdown file in the `_posts` folder, named with its date and a short title: `2027-01-15-first-light.md`. The lines between the two `---` marks at the top are its settings: `title` is required, `lede` and `author` are optional.

This first paragraph is what the blog page shows under the title, unless the post has a `lede`.

<!--more-->

## A heading inside a post

Body text is set in the editorial serif at a comfortable reading size. **Bold** and *italic* work as usual, and so do [links](https://misrule.live).

### A smaller heading

- A list item
- Another, with `inline code`
- A third

1. Numbered lists
2. work too

> A quotation stands apart from the text, with an orange rule beside it.

```yaml
# A block of code or configuration
title: "Writing a post"
```

| Column | Another |
| --- | --- |
| Tables | are set in the interface sans |
| and scroll | sideways on a phone if they are wide |

Put pictures in `assets/img/` and give every one a description:

![The MISRULE mark, a folded paper form]({{ "/assets/img/misrule-mark.png" | relative_url }})

---

A line of three dashes makes a rule, like the one above.
