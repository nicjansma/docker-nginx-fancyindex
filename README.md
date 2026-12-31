# docker-nginx-fancyindex

Lightweight [NGINX](https://nginx.org/) + [FancyIndex](https://github.com/aperezdc/ngx-fancyindex)
image built from Alpine's official packages — a self-hosted, minimal file server.

Unlike most prebuilt FancyIndex images, **both** `nginx` and
`nginx-mod-http-fancyindex` are installed together from Alpine's repository, so
the nginx binary and the module always come from the same build and never
version-mismatch. Because the base is `alpine:latest` and CI builds with
`--pull --no-cache`, every weekly run tracks the latest nginx automatically.

## Usage

```bash
docker build -t nginx-fancyindex .

docker run -d --name fileserver \
  -p 8080:80 \
  -v "$PWD/files:/usr/share/nginx/html:ro" \
  nginx-fancyindex
```

Open <http://localhost:8080/> — a FancyIndex directory listing of `./files/`.

Files are served read-only from `/usr/share/nginx/html`.

## Image rebuilds

This repo pushes the image weekly (Mondays 03:00 UTC) to keep up with upstream
nginx/security updates, via two CI pipelines:

| Forge           | Workflow                      | Registry                     | Platforms     | Provenance                              |
| --------------- | ----------------------------- | ---------------------------- | ------------- | --------------------------------------- |
| GitHub          | `.github/workflows/build.yml` | `ghcr.io`, [Docker Hub][hub] | amd64, arm64  | ✅ max provenance + signed attestations |
| Gitea (private) | `.gitea/workflows/build.yml`  | `$IMAGE_NAME`                | amd64         | —                                       |

[hub]: https://hub.docker.com/r/nicjansma/nginx-fancyindex

Both trigger on a weekly `schedule`, on `workflow_dispatch` (manual run), and
on pushes to `main`. The GitHub workflow builds each architecture natively
(`ubuntu-latest` and `ubuntu-24.04-arm` runners) and publishes a single
multi-platform image. It additionally attaches **max-level provenance and an
SBOM** to the image and generates a **signed in-toto provenance attestation**
on both registries.

## Files

- `Dockerfile` — builds `nginx` + `nginx-mod-http-fancyindex` from `alpine:latest`
- `nginx.conf` — main config; loads `/etc/nginx/modules/*.conf` (auto-loads the
  dynamic FancyIndex module)
- `default.conf` — default server block enabling FancyIndex on `/`
- `index.html` — a tiny landing page in the document root

## AI Disclosure

This project was 100% AI generated.  It has been reviewed, tweaked and tested by Nic.  It is being supported by Nic.
