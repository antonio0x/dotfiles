-- Java/Quarkus test adapter for neotest.
--
-- `optional = true` means this only applies once neotest itself is present,
-- which comes from the LazyVim test.core extra. Enable it with :LazyExtras if
-- you want to run Java tests from the editor; until then this file is inert,
-- exactly as it was on the previous machine.
return {
  "nvim-neotest/neotest",
  optional = true,
  dependencies = { "rcasia/neotest-java" },
  opts = {
    adapters = {
      ["neotest-java"] = {
        -- JUnit 5 by default, which is what Quarkus generates.
        junit_jar = nil,
      },
    },
  },
}
