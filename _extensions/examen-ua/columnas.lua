local function cell_to_latex(cell)
  local doc = pandoc.Pandoc(cell.contents)
  local out = pandoc.write(doc, 'latex')
  return out:gsub('%s+$', '')
end

function Table(el)
  if not FORMAT:match 'latex' then
    return nil
  end

  local num_cols = #el.colspecs
  if num_cols == 0 then return nil end

  -- Detectar si tiene encabezados con texto
  local has_header = false
  local header_cells = {}
  if el.head and #el.head.rows > 0 then
    for _, cell in ipairs(el.head.rows[1].cells) do
      local txt = cell_to_latex(cell)
      if txt ~= '' then has_header = true end
      table.insert(header_cells, '\\textbf{' .. txt .. '}')
    end
  end

  -- Especificación de columnas: primera(s) ajustada(s), última flexible (X)
  local col_spec = '@{}'
  if has_header then
    for i = 1, num_cols - 1 do col_spec = col_spec .. 'l ' end
    col_spec = col_spec .. 'X@{}'
  else
    for i = 1, num_cols do col_spec = col_spec .. 'X ' end
    col_spec = col_spec .. '@{}'
  end

  local lines = {}
  if not has_header then
    table.insert(lines, '\\renewcommand{\\arraystretch}{1.45}')
  end
  table.insert(lines, '\\begin{tabularx}{\\linewidth}{' .. col_spec .. '}')

  if has_header then
    table.insert(lines, table.concat(header_cells, ' & ') .. ' \\\\')
  end

  for _, body in ipairs(el.bodies) do
    for _, row in ipairs(body.body) do
      local row_cells = {}
      for _, cell in ipairs(row.cells) do
        local txt = cell_to_latex(cell):gsub('^%(%s*%)', '\\hueco')
        table.insert(lines, '') -- separador limpio
        table.remove(lines)
        table.insert(row_cells, txt)
      end
      table.insert(lines, table.concat(row_cells, ' & ') .. ' \\\\')
    end
  end

  table.insert(lines, '\\end{tabularx}')
  if not has_header then
    table.insert(lines, '\\renewcommand{\\arraystretch}{1.0}')
  end

  return pandoc.RawBlock('latex', table.concat(lines, '\n'))
end

function Div(el)
  if not FORMAT:match 'latex' then return nil end
  if el.classes:includes('columnbreak') then
    return pandoc.RawBlock('latex', '\\columnbreak')
  end
end