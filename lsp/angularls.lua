-- Angular Language Server: templates (.component.html / htmlangular) e
-- templates inline em .ts. Usa o typescript e o @angular/language-service
-- do projeto (node_modules), caindo para os do pacote do Mason.

local function probe_dirs(root)
  local mason = vim.fn.stdpath('data') .. '/mason/packages/angular-language-server/node_modules'
  -- O Mason instala o @angular/language-service aninhado dentro do language-server
  local dirs = { mason, mason .. '/@angular/language-server/node_modules' }
  if root then
    table.insert(dirs, 1, root .. '/node_modules')
  end
  return table.concat(dirs, ',')
end

---@type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local probes = probe_dirs(config.root_dir)
    return vim.lsp.rpc.start({
      'ngserver',
      '--stdio',
      '--tsProbeLocations', probes,
      '--ngProbeLocations', probes,
    }, dispatchers, { cwd = config.root_dir })
  end,
  filetypes = { 'typescript', 'html', 'htmlangular', 'typescriptreact', 'typescript.tsx' },
  -- Só ativa em projetos Angular
  root_markers = { 'angular.json', 'nx.json', 'project.json' },
  workspace_required = true,
}
