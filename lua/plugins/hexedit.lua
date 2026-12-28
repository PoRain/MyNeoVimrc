require("hexedit").setup({
  open_cmd = "vsplit",          -- Default. Use e.g. "vsplit" to open in a split.
  bytes_per_line = 16,           -- Any even integer >= 2.
  page_bytes = 4096,             -- Bytes per page (rounded to a multiple of bytes_per_line).
  visible_pages = 3,             -- Number of adjacent pages loaded in the sliding window.
  write_chunk_size = 65536,      -- Streaming chunk size used during saves.
  search_chunk_size = 65536,     -- Streaming chunk size used during file-wide search.
  auto_page_switch = true,       -- Smoothly slide pages as the cursor moves.
  auto_page_switch_margin = 16,  -- Edge margin when visible_pages == 2.
  undo_limit = 500,              -- Maximum undo history entries.
})
