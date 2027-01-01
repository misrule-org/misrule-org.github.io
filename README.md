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

## The styles

| File | What it holds |
| --- | --- |
| `assets/css/tokens.css` | Every color, space, text style and width, plus the fonts. Start here: change a value once and it changes everywhere. |
| `assets/css/misrule.css` | The components: buttons, tags, sheets, header, hero, sections, footer (`mr-` classes). |
| `assets/css/site.css` | Page furniture, the article layout for posts and pages, and the blog list (`site-` classes and `.prose`). |
| `assets/fonts/` | See `assets/fonts/NOTICE.md` for licenses. |
| `assets/img/mark.svg`, `misrule-mark.png` | `mark.svg` is the flat color vector; `misrule-mark.png` is the full rendering at 760px. |

Some habits that keep the site readable for everyone:

- **Text:** use a text style, such as `font: var(--text-label);`, and put it first in the rule.
- **Sizes:** use `rem`, not `px`, so they follow the font size a reader has set in their browser. Divide pixels
  by 16. Borders, shadows and corners stay in `px`.
- **Anything with words in it:** use `min-height`, not `height`, so it can grow.
- **Breakpoints:** they are in `rem` too, and listed in `tokens.css`.

To test, set the browser's default font size to 32 and check the pages at 320, 900 and 1280 pixels wide.

## How it behaves

- **Light and dark:** the site is light for everybody, whatever their system setting, because that is the
  palette it was designed in. A reader can choose dark with the switch in the header; the choice is remembered
  in that browser.
- **Phones:** the header folds into a menu, and the hero shows its words and button only.
- **Handwriting:** the handwritten tagline switches to plain type for readers who ask their system for more
  contrast.
- **Scripts:** two small scripts: one closes the phone menu after a link is chosen, one runs the light/dark
  switch. Everything else works without them; with scripts off the switch is hidden and the site stays light.
