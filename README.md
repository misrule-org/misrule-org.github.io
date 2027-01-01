# MISRULE website

The MISRULE website, as a [Jekyll](https://jekyllrb.com) site: plain files in, a static site out. It is built
from the MISRULE design system and looks the same as the sample home page there.

## What is where

| You want to change | Edit |
| --- | --- |
| Any word on the home page | `_data/home.yml` |
| The list of instruments | `_data/instruments.yml` |
| The links in the header and footer | `_data/navigation.yml` |
| The site's name, address, description and the line at the foot of every page | `_config.yml` |
| The picture shown when a page is shared | `assets/img/share.png` (1200 by 630) |
| The about page | `about.md` (not published yet; see below) |

The layouts are in `_layouts/` and the shared pieces (head, header, footer, post card) in `_includes/`.

## Writing a post

1. Copy `_drafts/writing-a-post.md` into `_posts/` and name it with the date and a short title:
   `2027-01-15-first-light.md`.
2. Set `title` at the top, and optionally `lede` (one or two sentences under the title), `author`, and
   `image` with `image_alt` (a header picture in `assets/img/` and its description). Header pictures are
   2.8:1, ideally 2000 by 714 pixels. The post shows the whole picture and the home page shows its middle
   third, so frame the subject in the center.
3. Write in Markdown below the second `---`. The draft shows everything a post can hold.
4. Commit it. The post appears in full at the top of the blog page and in the feed at `/feed.xml`.

The blog page shows posts in full, newest first, three to a page, with a list of every entry beside them.
To change how many go on a page, edit `paginate` in `_config.yml`.

The newest posts also appear on the home page as a row of small cards: picture, title, the `lede` (or the
post's opening) and date. A post without a picture shows the MISRULE mark. How many posts appear, and the
words of that section, are in `_data/home.yml` under `blog`.

The Blog link in the header and footer, and the "Follow by RSS" link, appear by themselves once there is a
first post. Until then nothing on the site leads to the empty blog page.

## Publishing the about page

`about.md` carries `published: false`. When it is written, delete that line and uncomment the About link in
`_data/navigation.yml`.

## Looking at it on your own computer

You need Ruby 3.1 or later.

```sh
bundle install
bundle exec jekyll serve --drafts
```

Then open http://localhost:4000. `--drafts` shows the files in `_drafts/`; leave it off to see the site as
visitors will.

## Putting it on GitHub Pages

1. Push this folder to a repository whose default branch is `main`.
2. In the repository, open **Settings > Pages** and set **Source** to **GitHub Actions**.
3. The workflow in `.github/workflows/pages.yml` builds and deploys the site on every push to `main`.

For the custom domain, enter `misrule.live` under **Settings > Pages > Custom domain** and follow GitHub's
instructions for the DNS records. `url` in `_config.yml` is already set to `https://misrule.live`.

If the site is first served from `username.github.io/repository-name`, nothing needs changing: the workflow
passes that path to Jekyll, and every link in the templates goes through `relative_url`.

After the first `bundle install`, commit the `Gemfile.lock` it writes, so every build uses the same versions.

## What comes from the design system

| File | From | Rule |
| --- | --- | --- |
| `assets/css/tokens.css` | the design system's `tokens.css` | Do not edit here. Two additions are marked in the file: font paths, and a block that follows the reader's light or dark setting. |
| `assets/css/misrule.css` | the design system's `components/bundle.css` | Do not edit here. Copy it again when the design system changes. |
| `assets/fonts/` | the design system's `fonts/` | See `assets/fonts/NOTICE.md` for licenses. |
| `assets/img/mark.svg`, `misrule-mark.png` | the Logos group | `mark.svg` is the flat color vector; `misrule-mark.png` is the full rendering at 760px. |
| `assets/css/site.css` | written for this site | The article layout for posts and pages, the blog list and a few page basics. These are not in the design system yet. |

The templates use the design system's class names (`mr-header`, `mr-hero`, `mr-section`, `mr-sheet`, `mr-tag`,
`mr-statement`, `mr-footer`, `mr-btn`) with the same markup its components produce, so a change to
`misrule.css` carries straight through.

## How it behaves

- **Light and dark:** the site follows the reader's system setting until they use the switch in the header;
  their choice is then remembered in that browser. To force one for everybody, put `data-theme="light"` or
  `data-theme="dark"` on the `<html>` element in `_layouts/default.html` and take the switch
  (`_includes/theme-toggle.html`) out of `_includes/header.html`.
- **Phones:** the header folds into a menu, and the hero shows its words and button only.
- **Handwriting:** the handwritten tagline switches to plain type for readers who ask their system for more
  contrast.
- **Scripts:** two small scripts: one closes the phone menu after a link is chosen, one runs the light/dark
  switch. Everything else works without them; with scripts off the switch is hidden and the site follows the
  system setting.
