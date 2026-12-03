-- On review pages (any document with `paper_title`), add a "paper card" at the
-- top of the body: paper title, venue, link, and the paper's authors with
-- optional LinkedIn / Google Scholar icons.
--
-- `paper_authors` accepts either plain strings or entries like:
--   - name: "Igor Labutov"
--     linkedin: "https://www.linkedin.com/in/..."
--     scholar: "https://scholar.google.com/citations?user=..."
local stringify = pandoc.utils.stringify

local function esc(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function field(v)
  if v == nil then return nil end
  local s = stringify(v)
  if s == "" then return nil end
  return s
end

local function icon(href, cls, label, name)
  return string.format(
    '<a class="paper-card-icon" href="%s" target="_blank" rel="noopener" aria-label="%s: %s" title="%s"><i class="bi %s"></i></a>',
    esc(href), esc(label), esc(name), esc(label), cls)
end

local function author_html(a)
  local name, linkedin, scholar
  if pandoc.utils.type(a) == "table" and a.name ~= nil then
    name, linkedin, scholar = field(a.name), field(a.linkedin), field(a.scholar)
  else
    name = field(a)
  end
  if not name then return nil end
  local out = '<span class="paper-card-author">' .. esc(name)
  if linkedin then out = out .. icon(linkedin, "bi-linkedin", "LinkedIn", name) end
  if scholar then out = out .. icon(scholar, "bi-google", "Google Scholar", name) end
  return out .. "</span>"
end

function Pandoc(doc)
  local meta = doc.meta
  local paper_title = field(meta.paper_title)
  if not paper_title or not FORMAT:match("html") then return nil end

  local parts = { '<div class="paper-card">', '<div class="eyebrow">Paper</div>' }
  local link = field(meta.link)
  if link then
    table.insert(parts, string.format('<p class="paper-card-title"><a href="%s">%s</a></p>', esc(link), esc(paper_title)))
  else
    table.insert(parts, '<p class="paper-card-title">' .. esc(paper_title) .. "</p>")
  end

  local venue = field(meta.venue)
  if venue then table.insert(parts, '<p class="paper-card-venue">' .. esc(venue) .. "</p>") end

  if meta.paper_authors then
    local list = meta.paper_authors
    if pandoc.utils.type(list) ~= "List" then list = { list } end
    local items = {}
    for _, a in ipairs(list) do
      local h = author_html(a)
      if h then table.insert(items, h) end
    end
    if #items > 0 then
      table.insert(parts, '<p class="paper-card-authors">' .. table.concat(items, '<span class="sep"> · </span>') .. "</p>")
    end
  end

  local code = field(meta.code_data)
  if code then
    table.insert(parts, string.format('<p class="paper-card-venue">Code/data: <a href="%s">%s</a></p>', esc(code), esc(code)))
  end

  table.insert(parts, "</div>")
  doc.blocks:insert(1, pandoc.RawBlock("html", table.concat(parts, "\n")))
  return doc
end

-- Critic annotations (`<!-- critic ... -->`, inserted by /lit:critique) are
-- notes for Luqman, never for readers: drop them so they don't ship in the
-- page source. /lit:publish still blocks on any HTML comment left in the body.
local function is_critic(el)
  return el.format:match("html") and el.text:match("^%s*<!%-%-%s*critic") ~= nil
end
function RawBlock(el) if is_critic(el) then return {} end end
function RawInline(el) if is_critic(el) then return {} end end
