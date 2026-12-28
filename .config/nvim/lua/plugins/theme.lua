return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#0a0314",
        dark_bg = "#08020f",
        darker_bg = "#05020a",
        lighter_bg = "#1c0a2c",

        fg = "#e0e6ff",
        dark_fg = "#9ca2bd",
        light_fg = "#eef1ff",
        bright_fg = "#ffffff",
        muted = "#aa5abc",

        red = "#e53e61",
        yellow = "#f2e42e",
        orange = "#ff7a4d",
        green = "#5cb960",
        cyan = "#3df2f2",
        blue = "#3298fa",
        magenta = "#b82aff",
        brown = "#731f31",

        bright_red = "#ff5779",
        bright_yellow = "#ffff4d",
        bright_green = "#70d674",
        bright_cyan = "#59ffff",
        bright_blue = "#50b0ff",
        bright_magenta = "#d25dff",

        accent = "#3298fa",
        cursor = "#ffffff",
        foreground = "#e0e6ff",
        background = "#0a0314",
        selection = "#1c0a2c",
        selection_foreground = "#ffffff",
        selection_background = "#1c0a2c",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
