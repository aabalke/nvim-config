return {
  {
    "sedyh/ebitengine-kage-vim",
    ft = "kage",       -- lazy-load only when a .kage file is opened
  },

  -- optional: only needed if you also want the UltiSnips snippets
  {
    "SirVer/ultisnips",
    ft = "kage",
    dependencies = { "honza/vim-snippets" }, -- optional extra snippets
  },
}
