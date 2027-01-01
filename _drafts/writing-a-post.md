---
title: "Writing a post"
lede: "A draft that shows what a post can hold. It is never published; copy it to start a real one."
author: "Your name"
image: /assets/img/sample-header.png
image_alt: "The MISRULE mark, a folded paper form"
---

A post is a Markdown file in the `_posts` folder, named with its date and a short title: `2027-01-15-first-light.md`. The lines between the two `---` marks at the top are its settings: `title` is required; `lede`, `author`, `image` and `image_alt` are optional.

`image` is the header picture: it sits at the top of the post, on the post's card on the home page, and in the preview when the post is shared. Put the file in `assets/img/` and make it 2.8 times as wide as it is tall: 2000 by 714 pixels is the standard. The post shows the whole picture; the home page shows only its middle third, so keep the subject in the center and let the outer thirds be scenery. `image_alt` describes it for readers who cannot see it.

This opening, up to the `more` mark below, is what the post's card on the home page shows under the title, unless the post has a `lede`.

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
