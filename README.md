# My Neovim config

This is my current Neovim configuration. This is not a generic or customization oriented config: my current focus is on machine learning research on `Python` and `Quarto`, using tools like virtual environments, and web development (`Go`, `Next.js`, `TypeScript`, `TailwindCSS`, etc.). There is built-in support for many other languages, but you need to investigate yourself. Nonetheless, hopefully it is easy to tweak for other purposes.

## Performance

I'm using a lot of plugins (+100!). This can be scary as it generally correlates to poor performance, and performance is a top reason why a lot of people use n/vim. However, this config runs at a fair speed thanks, mostly, to lazy loading: most plugins are only loaded when used via their commands or on specific events. I am dropping a personally acceptable amount of performance for great functionality gains, which in my view and for my use cases is worth it.

Startup times vary depending on the file type. In particular, `markdown` and `quarto` files take some 100 ms more to load due to fancy rendering. Performance when editing and navigating files is generally very good, with minimal input lag differences compared to vanilla Neovim.

## Installer

You can install this config by cloning the repo and performing `make install` from root. The installer has been tested on MacOS, other systems may not work. In any case, if you encounter issues running it, you can always simply run each line of the script `scripts/install.sh` in your shell; there, you can see all steps and tools necessary for this config to work well, and you can install them in a way that works for your system. It is also highly recommended to install a [nerdfont](https://www.nerdfonts.com/) of your choice.

## Tips

`w`, `e`, and `b` move through subwords, including parts of camelCase and snake_case names.

Use `<leader>H` to pick a top-bar breadcrumb. Breadcrumbs show symbols for the active split and keep that context while a dropdown is open.

In a CodeDiff tab, `<leader>h` opens Outline for the selected file without leaving the diff. Revision buffers use Markdown headings or available Tree-sitter symbols because CodeDiff keeps LSPs detached from them. Select a file in the explorer first.
CodeDiff's hunk actions use `<leader>gxs` (stage), `<leader>gxu` (unstage), and `<leader>gxr` (discard), leaving `<leader>h` immediately available for Outline.
CodeDiff's side explorer opens in tree view; press `i` there to switch between tree and list views.
CodeDiff wraps lines in its inline view. Side-by-side and conflict views keep lines unwrapped to preserve pane alignment.
For Python files, Outline skips `pytest_language_server` so `ty` can provide document symbols.

The debugger loads on the first debugging command or mapping, such as `:DapContinue` or `<leader>db`. Saved breakpoint signs appear in the gutter once the debugger loads.

Split sizes stay fixed when switching windows; use Alt+arrow keys to resize them manually.

In Herdr or tmux, automatic sessions are separated by tab or window. Files over 2 MB open in a new pane with the minimal Neovim config by default.

Canola and canola-collection are installed from [Forgejo](https://forge.barrettruth.com/barrettruth/canola.nvim), with Canola on the `canola` branch.

Overleaf uses the local `~/dev/overleaf.nvim` checkout, Canola, and workspaces under `~/.overleaf`. Open a project with `<leader>oo`; saved text synchronizes automatically. `<leader>f` and `<leader>s` use Overleaf files and search in a project buffer. Local compilation uses saved inputs and opens the PDF; start watch mode explicitly with `<leader>ow` and stop it with `<leader>oW`.

| Overleaf key | Action |
| --- | --- |
| `<leader>oe` | Explorer |
| `<leader>ob` | Build saved files |
| `<leader>os` | Local-save and synchronization status |
| `<leader>oS` | Rescan saved files |
| `<leader>oxl` | List held files |
| `<leader>oxr` | Resolve current file |
| `<leader>oxc` | Resolve with CodeDiff |
| `<leader>oxh` / `<leader>oxH` | Resolve live / persistent undo |
| `<leader>oxe` | Review recovery versions |
| `<leader>oxk` | Review writer locks |
| `<leader>ocd` | Retained comment drafts |

On macOS, fff.nvim builds its native library from source with symbol stripping disabled to avoid a [Rust Mach-O alignment bug](https://github.com/rust-lang/rust/issues/157750). This requires Rust/Cargo and the Xcode Command Line Tools. To rebuild it, run `:Lazy build fff.nvim`, then restart Neovim. Other platforms use the plugin's binary downloader with a source-build fallback.

To connect to a remote file-system via SSH:
1. Use `ssh-add` to add the private key you use to identify with the server.
2. Start Neovim as `nvim canola-ssh://<user>@<ip>:<port>/`

## Acknowledgments

This config is just the work of the Neovim team and contributors, as well as the developers who contribute to the Neovim plugin ecosystem, glued together in a certain way. Much appreciation for this community!

Initially when starting to write this config, I took as reference boilerplate code from many open source configs out there in order to develop different parts and features. These include (but are not limited to):

- [LunarVim](https://github.com/LunarVim/LunarVim)
- [NvChad](https://github.com/NvChad/NvChad)
- EdenEast's [config](https://github.com/EdenEast/nyx/tree/8a9819e4ea11193434b2366b9f1d65ed3a4661f3/config/.config/nvim)
