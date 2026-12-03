-- Keeps each question (a heading that starts with "Question" and everything
-- under it, up to the next heading) on a single page in typst PDFs. Must run post-quarto so page breaks are already resolved.
--
-- - A page break inside a question splits it into parts, and each part is kept
--   together. Use this for questions that are longer than a page.
-- - If a question or part doesn't fit on a page, it's allowed to break so that
--   nothing gets cut off.

local typst_function = [[
#let keep-together(body) = layout(size => {
  let height = measure(block(width: size.width, body)).height
  block(width: 100%, breakable: height > size.height, body)
})
]]

local function has_pagebreak(el)
  local found = false
  local function check(raw)
    if raw.text:match("#pagebreak") then found = true end
  end
  pandoc.Blocks({ el }):walk({ RawBlock = check, RawInline = check })
  return found
end

function Pandoc(doc)
  if not FORMAT:match("typst") then
    return nil
  end

  local out = pandoc.Blocks({ pandoc.RawBlock("typst", typst_function) })
  local part = pandoc.Blocks({})
  local in_question = false

  local function flush()
    if #part > 0 then
      out:insert(pandoc.RawBlock("typst", "#keep-together["))
      out:extend(part)
      out:insert(pandoc.RawBlock("typst", "]"))
      part = pandoc.Blocks({})
    end
  end

  local function add(blocks)
    for _, el in ipairs(blocks) do
      if el.t == "Div" and has_pagebreak(el) then
        add(el.content)
      elseif has_pagebreak(el) then
        flush()
        out:insert(el)
      elseif el.t == "Header" then
        flush()
        in_question = pandoc.utils.stringify(el):match("^Question") ~= nil
        if in_question then part:insert(el) else out:insert(el) end
      elseif in_question then
        part:insert(el)
      else
        out:insert(el)
      end
    end
  end

  add(doc.blocks)
  flush()
  doc.blocks = out
  return doc
end
