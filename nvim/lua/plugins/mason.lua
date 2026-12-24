return {
    {
        "mason-org/mason.nvim",
        lazy = false,
        opts = {},
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        lazy = false,
        dependencies = {
            "mason-org/mason.nvim",
        },
        opts = {
            ensure_installed = {
                -- Language servers
                "astro-language-server",
                "docker-compose-language-service",
                "intelephense",
                "marksman",
                "rust-analyzer",
                "typescript-language-server",
                "yaml-language-server",

                -- Formatters
                "prettier",
                "php-cs-fixer",
                "pretty-php",

                -- Linters
                "yamllint",
            },

            auto_update = false,
            run_on_start = true,
        },
    },
}
