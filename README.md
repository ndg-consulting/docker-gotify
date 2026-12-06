# docker-gotify

[![auto-update](https://github.com/ndg-consulting/docker-gotify/actions/workflows/auto-update.yml/badge.svg)](https://github.com/ndg-consulting/docker-gotify/actions/workflows/auto-update.yml)
[![dockerhub](https://github.com/ndg-consulting/docker-gotify/actions/workflows/dockerhub.yml/badge.svg)](https://github.com/ndg-consulting/docker-gotify/actions/workflows/dockerhub.yml)
![Docker Pulls](https://img.shields.io/docker/pulls/ndgconsulting/gotify)

Installs Gotify into a Debian-based [s6-overlay](https://github.com/just-containers/s6-overlay) container.

[![Gotify](https://raw.githubusercontent.com/gotify/images/master/logo-256x256.png)](https://gotify.net/)

## Tag

Several tags are available:

- latest: see debian
- debian: [Dockerfile_debian](Dockerfile_debian)

## Description

Gotify is a simple self-hosted push notification server written in [Go](https://golang.org/) with [clients](https://gotify.net/#clients) for all platforms, a simple [REST API](https://gotify.net/docs/api) and support for plugins.

[https://gotify.net/](https://gotify.net/)

> **Note — why Debian (not Alpine)?**
>
> The official `gotify-linux-amd64` release binary is dynamically linked
> against **glibc** (it requires `libc.so.6` ≥ 2.33), so it cannot run on
> Alpine/musl. This image therefore uses the `ndg-consulting/debian-s6` base, the

## Usage

```
docker create --name=gotify \
  -v gotify:/config \
  -e UID=<UID default:12345> \
  -e GID=<GID default:12345> \
  -e AUTOUPGRADE=<0|1 default:0> \
  -e TZ=<timezone default:Europe/Brussels> \
  -p 80:80 \
  ndgconsulting/gotify

docker start gotify
```

> **Note:** `-v ...:/config` mounts a persistent volume for the Gotify
> database (SQLite), uploaded images and plugins. Without it you lose all
> applications, clients and messages on every container recreation.

The web UI and the REST API are served on port **80** by default. Change it
with `GOTIFY_SERVER_PORT` (see [Gotify configuration](https://gotify.net/docs/server/configuration)).

## Environment Variables

When you start the `gotify` image, you can adjust the configuration of the `gotify` instance by passing one or more environment variables on the `docker run` command line.

### `UID`

This variable is not mandatory and specifies the user id that will be set to run the application. It has default value `12345`.

### `GID`

This variable is not mandatory and specifies the group id that will be set to run the application. It has default value `12345`.

### `AUTOUPGRADE`

This variable is not mandatory and specifies if the container has to launch software update at startup or not. Valid values are `0` and `1`. It has default value `0`.

### `TZ`

This variable is not mandatory and specifies the timezone to be configured within the container. It has default value `Europe/Brussels`.

## Gotify configuration

Gotify v3 is configured **entirely via `GOTIFY_*` environment variables**
(there is no config file). The image pre-sets the following values, all
pointing at the `/config` volume:

| Variable | Default in this image |
| --- | --- |
| `GOTIFY_SERVER_PORT` | `80` |
| `GOTIFY_DATABASE_CONNECTION` | `/config/gotify.db` |
| `GOTIFY_UPLOADEDIMAGESDIR` | `/config/images` |
| `GOTIFY_PLUGINSDIR` | `/config/plugins` |

To configure anything else (default account, registration, SSL, database
backend, …), pass the matching `GOTIFY_*` variable at container creation. For
example:

```
docker create --name=gotify \
  -v gotify:/config \
  -p 80:80 \
  -e GOTIFY_DEFAULTUSER_NAME=admin \
  -e GOTIFY_DEFAULTUSER_PASS=your-strong-password \
  -e GOTIFY_REGISTRATION=false \
  ndg-consulting/gotify
```

The full list of supported variables is documented upstream:
[Server configuration](https://gotify.net/docs/server/configuration).

> **Note:** the default account (`admin`/`admin`) is only created on the
> **first** start, when the database is initialized. Changing
> `GOTIFY_DEFAULTUSER_PASS` afterwards has no effect — change the password in
> the web UI instead.

## Notes

- This container is built using [s6-overlay](https://github.com/just-containers/s6-overlay)
- The docker entrypoint can upgrade operating system at each startup. To enable this feature, just add `-e AUTOUPGRADE=1` at container creation.
- An helm chart is available in the [chart folder](chart) with an example [values.yaml](chart/values.yaml)

## Issues

If you encounter an issue please open a ticket at [github](https://github.com/ndg-consulting/docker-gotify/issues)
