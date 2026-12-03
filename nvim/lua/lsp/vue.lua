-- vtsls (z @vue/typescript-plugin) jest skonfigurowany w lsp/vtsls.lua.
-- Nie ustawiaj tu globalPlugins/filetypes dla vtsls: vim.lsp.config nadpisuje
-- listy zamiast je łączyć, więc zgubiłby się plugin svelte.
vim.lsp.config("vue_ls", {})
