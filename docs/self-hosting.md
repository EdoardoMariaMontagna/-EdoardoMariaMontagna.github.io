# Hosting the site on your own server

The site is a folder of static files. Any web server can serve it.

## 1. Point the site at its new address

Change one line in `zola.toml`:

```toml
base_url = "https://example.org"
```

## 2. Build and copy

```sh
zola build
rsync -a --delete public/ user@server:/srv/site/
```

## 3. Serve it

With [Caddy](https://caddyserver.com) (Apache-2.0), which obtains and renews the TLS certificate by itself:

```caddy
example.org {
	root * /srv/site
	file_server
	encode zstd gzip
	handle_errors {
		@404 expression {err.status_code} == 404
		rewrite @404 /404.html
		file_server
	}
	header {
		Content-Security-Policy "default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'"
		Strict-Transport-Security "max-age=31536000"
		X-Content-Type-Options "nosniff"
		Referrer-Policy "no-referrer"
		Permissions-Policy "interest-cohort=(), browsing-topics=()"
	}
	@assets path *.css *.svg
	header @assets Cache-Control "public, max-age=31536000, immutable"
}
```

The stylesheet links carry a content hash (`style.css?h=…`), so assets can be cached for a year: a new version gets a new URL.

On a server, HTTP headers can do what GitHub Pages does not allow, such as `frame-ancestors`. The `<meta>` Content-Security-Policy in the pages can then stay as a second line of defence.
