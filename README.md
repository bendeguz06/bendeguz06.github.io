# Bendeguz Borbely-Ipkovich

Build the site with `bundle install` and `bundle exec jekyll build`. Use
`bundle exec jekyll serve` to preview it locally.

## Blog posts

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

GitHub Pages serves these figures as static files. The Rule 90 post includes
a working example of both formats.
