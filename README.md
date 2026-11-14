# cloudchat-tech

Code for the CloudChat.tech website.

## Development References

- [Hexo Docs](https://hexo.io/docs/)
- [Nunjucks Docs](https://mozilla.github.io/nunjucks/templating.html)
- [Tailwindcss Docs](https://tailwindcss.com/docs)

## Dev Container Tips

Use Podman as the container runtime. In VS Code, set
`dev.containers.dockerPath` to `podman` and ensure your Podman machine is running.

The container mounts these host package configurations read-only so installs use
your configured package endpoints:

| Tool | Host configuration | Container configuration |
| ---- | ------------------ | ----------------------- |
| npm (also used by pnpm/Yarn Classic) | `~/.npmrc` | `/home/node/.npmrc` |
| pip | `/Library/Application Support/pip/pip.conf` (staged; see below) | `/etc/pip.conf` |
| uv | `~/.config/uv/uv.toml` | `/home/node/.config/uv/uv.toml` |

All three files must exist before opening the container. If your pip config is
elsewhere, set `CLOUDCHAT_PIP_CONFIG` in the environment used to launch VS Code
to its absolute path (for example, `$HOME/.config/pip/pip.conf` on Linux).
Because Podman's macOS VM cannot mount `/Library` directly, the host-side
initialization script refreshes a private copy of the pip config at
`~/.cache/cloudchat-devcontainer/pip.conf` before container startup. This file is
readable only by your user and is the file mounted read-only into the container.
Keep endpoint values and credentials in your host configuration, not this repo.
Any environment variables or certificate files referenced by those configurations
must also be made available inside the container.

The image supplies Node 22, matching `.nvmrc`; startup verifies the installed
version without downloading Node. Hexo CLI and project dependencies install only
after the host configurations are mounted. pip and uv settings are available if
you use those tools; the container does not install Python tooling.
After changing this setup, run **Dev Containers: Rebuild and Reopen in Container**.
These mounts configure package installs, not the initial container image pull.

Ensure that you have git configured correctly to pass along credentials:
[Sharing Git credentials with your container](https://code.visualstudio.com/remote/advancedcontainers/sharing-git-credentials)

It is highly recommended to utilize the git credential manager.
