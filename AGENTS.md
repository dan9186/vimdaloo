# Agent Instructions

<Overview>
Vimdaloo is a personal Vim configuration that makes Vim more IDE-like. Clone it as `~/.vim` to use its plugins, settings, and file templates.
</Overview>

<TechStack>
- Vim (not Neovim; version unspecified) and Vimscript
- Bash for `run.sh`
- Pathogen loads plugins; Git submodules pin plugins under `bundle/`
</TechStack>

<BuildValidate>
```sh
vim -Nu vimrc -n -es -c 'qa!'
```

```sh
git submodule status
```
</BuildValidate>

<RepositoryLayout>
| Directory | Purpose |
|---|---|
| `autoload/` | Pathogen plugin loader |
| `bundle/` | Plugin Git submodules |
| `backup/`, `swap/` | Vim backup and swap files |
| `fonts/` | Powerline-compatible fonts |
| `spell/` | Custom spelling additions |
| `templates/` | Templates for new files |
</RepositoryLayout>

<ArchitectureNotes>
- `vimrc` contains Vim settings and plugin configuration; `~/.vimrc` is linked to `~/.vim/vimrc` by `run.sh`.
- `run.sh` installs prerequisites, builds YouCompleteMe, archives an existing `~/.vimrc`, and links the repository config during setup.
- Plugins are loaded through Pathogen; YouCompleteMe needs its install build step after checkout.
</ArchitectureNotes>

<KeyConventions>
- Keep plugin configuration in `vimrc`, grouped under a comment naming the plugin.
- Add or remove plugins as Git submodules under `bundle/` and keep `.gitmodules` and the `bundle/` index entries in sync.
- Preserve the global three-column tab indentation and follow existing filetype-specific overrides in `vimrc`.
- Keep Vim's backup and swap paths in the dedicated `backup/` and `swap/` directories.
</KeyConventions>

<UpdateProtocol>
When changes or conversations suggest durable repository-wide facts or conventions, propose the exact addition, update, or removal. Classify proposed conventions as hard rules or guidelines. Wait for explicit approval before editing this file, and remove stale guidance only within the approved scope.
</UpdateProtocol>
