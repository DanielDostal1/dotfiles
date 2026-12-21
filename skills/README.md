# Global skills

From the dotfiles root, create the parent directory first so the installer’s
`~/.agents/.skill-lock.json` stays local:

```sh
mkdir -p ~/.agents
stow --target="$HOME" skills
```

If `~/.agents/skills` already exists as a directory, merge its contents into
`skills/.agents/skills` and move the original aside before stowing. The whole
`skills` directory must be a symlink for new installs to land in this repo.

After adding, updating, or removing global skills, review `git status -- skills`.
