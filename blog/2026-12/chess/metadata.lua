-- Use the same Markdown fields for search results, shared links and the byline.
function Meta(meta)
  local function field(key)
    return pandoc.utils.stringify(assert(meta[key], "Missing article field: " .. key))
  end

  local article = {
    ["@context"] = "https://schema.org",
    ["@type"] = "BlogPosting",
    mainEntityOfPage = field("canonical_url"),
    headline = field("title"),
    description = field("description-meta"),
    image = field("og_image"),
    datePublished = field("date-meta"),
    inLanguage = field("lang"),
    author = { ["@type"] = "Person", name = field("author"), url = "https://shukla.io/" }
  }

  local head = [[
<link rel="canonical" href="$canonical_url$" />
<link rel="alternate" type="application/rss+xml" title="$author$" href="https://shukla.io/blog/rss.xml" />
<meta name="robots" content="max-image-preview:large" />
<meta property="og:type" content="article" />
<meta property="og:site_name" content="$author$" />
<meta property="og:url" content="$canonical_url$" />
<meta property="og:title" content="$title$" />
<meta property="og:description" content="$description-meta$" />
<meta property="article:published_time" content="$date-meta$" />
<meta property="article:author" content="https://shukla.io/" />
<meta property="og:image" content="$og_image$" />
<meta property="og:image:type" content="image/png" />
<meta property="og:image:width" content="1200" />
<meta property="og:image:height" content="655" />
<meta property="og:image:alt" content="$og_image_alt$" />
<meta name="twitter:card" content="summary_large_image" />
<meta name="twitter:title" content="$title$" />
<meta name="twitter:description" content="$description-meta$" />
<meta name="twitter:image" content="$og_image$" />
<meta name="twitter:image:alt" content="$og_image_alt$" />
<script type="application/ld+json">$article$</script>
<script src="https://cdn.counter.dev/script.js" data-id="476c224d-08f5-44d4-a25a-005e5c890f79" data-utcoffset="-7" defer></script>]]

  local html = head:gsub("%$([%w_%-]+)%$", function(key)
    if key == "article" then
      return pandoc.json.encode(article):gsub("<", "\\u003c")
    end
    return field(key):gsub("&", "&amp;"):gsub('"', "&quot;"):gsub("<", "&lt;")
  end)
  meta["header-includes"] = pandoc.MetaBlocks({ pandoc.RawBlock("html", html) })
  return meta
end
