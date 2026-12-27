-- sqlite.lua: FFI bindings to libsqlite3. Used by Snacks.picker for persistent
-- frecency and history storage. libsqlite3 itself is a system package
-- (sandbox-claude's dev stack installs sqlite3 which brings libsqlite3-0).
vim.pack.add({ "https://github.com/kkharji/sqlite.lua" })
