-- sqlite.lua: FFI bindings to libsqlite3. Used by Snacks.picker for persistent
-- frecency and history storage. libsqlite3 itself is a system package
-- (sandbox-claude's dev stack installs sqlite3 which brings libsqlite3-0).
--
-- Point at the versioned shared object: the plain `libsqlite3.so` symlink only
-- exists when `libsqlite3-dev` is installed, but the runtime library is
-- always `libsqlite3.so.0` on Debian/Ubuntu.
vim.g.sqlite_clib_path = "libsqlite3.so.0"

vim.pack.add({ "https://github.com/kkharji/sqlite.lua" })
