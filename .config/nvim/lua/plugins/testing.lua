-- Testing con neotest + soporte Java/Quarkus
-- Para activar: :LazyExtras -> habilitar "test.core" y reiniciar
return {
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = {
      "rcasia/neotest-java",
    },
    opts = {
      adapters = {
        ["neotest-java"] = {
          -- JUnit 5 por defecto para Quarkus
          junit_jar = nil,
        },
      },
    },
  },
}
