# Bendeguz Borbely-Ipkovich

Build the site with `bundle install` and `bundle exec jekyll build`. Use
`bundle exec jekyll serve` to preview it locally.

## Coffee Sesh posts

Open [Pages CMS](https://app.pagescms.org), sign in with GitHub, and grant
the editor access to this repository. Select the repository and its `master`
branch. Open **Coffee Sesh** and create an entry.

1. Write the headline, a short introduction and the article in Markdown.
2. Save with **Publish on Coffee Sesh** off to keep a draft off the website.
   Drafts are committed to GitHub and visible to anyone who can read the repository.
3. Optionally select any combination of X, LinkedIn and Instagram. Add a
   caption or use the introduction. Upload a share image for Instagram.
4. Turn **Publish on Coffee Sesh** on and save. After GitHub Pages builds,
   the article appears in Coffee Sesh and the newest entry appears on the homepage.

### Connecting social accounts later

The site builds a [sharing feed](https://bendeguz06.github.io/blog/sharing.json)
from published entries with selected channels. Each record includes the article
URL, channels, caption and optional image. You can use these for manual sharing
now. Selecting a channel records your intent. Automatic delivery requires a
separately connected publisher.

When connecting a publisher, have it read the deployed feed, send only to the
selected accounts, and record a successful delivery per article URL and
channel. Retry failed deliveries individually and require an image before
sending to Instagram. Keep account tokens in the publisher's secret storage.

### Writing directly in the repository

Add a Markdown file at `_posts/YYYY-MM-DD-title.md` with `title` and
`description` in its YAML front matter. Jekyll uses the post layout, lists the
post at `/blog/`, and shows the newest entry on the homepage.

Write inline LaTeX as `$$x_i$$`. For a display equation, put the opening and
closing `$$` on lines of their own with a blank line around the block.
Kramdown protects the math during Markdown conversion. Posts load a local
copy of KaTeX 0.16.25 to render it as native MathML.

For a Typst figure, add a single-page `.typ` file to `assets/typst/` and run
`script/render-typst` with the Typst CLI installed. Commit the source and the
generated SVG together. Embed it in a post with descriptive alternative text:

```markdown
![Description of the figure]({{ '/assets/typst/figure.svg' | relative_url }})
```

GitHub Pages serves these figures as static files.

## Mitty proofs and disproofs

Add each research note to `_mitty_results/<slug>.html` with a title, description, date and unique homepage anchor. Jekyll generates its article at `/mitty/<slug>/`. Place its replayable Lean source at `_includes/mitty-proofs/<slug>.lean` and use the download wrapper in `mitty/proofs/myers-perry.lean` as the model for `mitty/proofs/<slug>.lean`. Both the article and download render the same source. The build fails if the article’s proof source is missing.

## Cloudflare Pages

The personal site also supports Cloudflare Pages. Both hosts serve the same Jekyll build, including Mitty at `/mitty/`. The publishing branch is `master`.

For the first deployment, create the Pages project named in `wrangler.toml` with `master` as its production branch, run `bundle exec jekyll build`, then run `npx wrangler pages deploy _site --branch master`. For subsequent deployments from GitHub, set the repository secret `CLOUDFLARE_API_TOKEN` to a Cloudflare token with Pages Edit access and the Actions variable `CLOUDFLARE_ACCOUNT_ID` to the account ID. Run the Cloudflare Pages workflow once or push a change to `master`.
