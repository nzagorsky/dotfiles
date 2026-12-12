local function helm_template(path)
    local chart = vim.fs.find("Chart.yaml", { path = vim.fs.dirname(path), upward = true, type = "file" })[1]
    if chart and vim.fs.relpath(vim.fs.dirname(chart) .. "/templates", path) then return "helm" end
end

local function compose(path) return helm_template(path) or "yaml.docker-compose" end

vim.filetype.add {
    filename = {
        ["compose.yaml"] = compose,
        ["compose.yml"] = compose,
        ["compose.override.yaml"] = compose,
        ["compose.override.yml"] = compose,
        ["docker-compose.yaml"] = compose,
        ["docker-compose.yml"] = compose,
        ["docker-compose.override.yaml"] = compose,
        ["docker-compose.override.yml"] = compose,
    },
    pattern = {
        [".*/templates/.*%.ya?ml"] = helm_template,
        [".*/templates/.*%.tpl"] = helm_template,
    },
}
