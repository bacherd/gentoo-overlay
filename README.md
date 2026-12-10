# bacherd – Gentoo overlay

Personal Gentoo overlay with ebuilds for software that is not in the main Gentoo tree.
A single repository holds all packages, just like `::gentoo` itself. Upstream source code is
**not** stored here: an ebuild only contains the recipe, and Portage fetches the sources
from upstream via `SRC_URI` at build time.

## Packages

| Package                         | Version          | Description                                  |
|---------------------------------|------------------|----------------------------------------------|
| `dev-python/falcon`             | 4.4.0            | ASGI/WSGI web framework                      |
| `dev-python/jack-client`        | 0.5.7            | JACK Audio Connection Kit client for Python  |
| `dev-python/python-osc`         | 1.10.3           | Open Sound Control in pure Python            |
| `dev-python/qdigitalmeter`      | 0.1.0            | Digital peak meter widget for Qt             |
| `media-sound/linux-show-player` | 0.6.5_p20260808  | Cue player for stage productions             |

All packages are keyworded `~amd64`.

## Adding the overlay

Repository: <https://github.com/bacherd/gentoo-overlay>. Portage knows the overlay as `bacherd`
(from `profiles/repo_name`), independent of the GitHub repository name.

### Using eselect-repository (recommended)

```bash
emerge --ask app-eselect/eselect-repository dev-vcs/git
eselect repository add bacherd git https://github.com/bacherd/gentoo-overlay.git
emaint sync -r bacherd
```

### Manually via repos.conf

Create `/etc/portage/repos.conf/bacherd.conf`:

```ini
[bacherd]
location = /var/db/repos/bacherd
sync-type = git
sync-uri = https://github.com/bacherd/gentoo-overlay.git
auto-sync = yes
```

Then sync:

```bash
emaint sync -r bacherd
```

### Installing packages

The packages are keyworded `~amd64` (testing), so a stable system ignores them by default.
Accept them once for the whole overlay in `/etc/portage/package.accept_keywords/bacherd`:

```
*/*::bacherd ~amd64
```

Dependencies from `::gentoo` that are themselves `~amd64` may still need to be accepted separately.

Then install a package as usual:

```bash
emerge --ask <category>/<package>
```

Package-specific notes, such as why a snapshot is packaged instead of a release, are kept as
comments in the respective ebuild.

## Repository layout

```
bacherd/
├── metadata/
│   └── layout.conf          # masters = gentoo, thin-manifests = true
├── profiles/
│   └── repo_name            # contains: bacherd
├── <category>/
│   └── <package>/
│       ├── <package>-<version>.ebuild
│       ├── Manifest         # source checksums, committed to git
│       └── metadata.xml
├── LICENSE              # GPL-2
├── README.md
└── .gitignore
```

## Adding a new package

1. Create `<category>/<package>/` and write the ebuild. Pick the eclass matching the build
   system: `cmake`, `meson`, `autotools`, `distutils-r1`, `cargo`, `go-module`.
2. Add a `metadata.xml`.
3. Generate the Manifest: `pkgdev manifest` (or `ebuild <file> manifest`).
4. Check it: `pkgcheck scan`.
5. Test build: `emerge --ask <category>/<package>`.
6. Commit with `pkgdev commit` or plain git.

For projects without releases, a `-9999` version with `inherit git-r3` works. Pinned versions
with a commit hash in `SRC_URI` are preferable.

## License

Ebuilds are licensed under the GPL v2 (see `LICENSE`), as is usual for the Gentoo tree. The built programs keep
their respective upstream licenses.
