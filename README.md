# mdgo

An early Hugo port of the MDx/MDUI homepage. This repository is a legacy theme prototype, not a complete blog theme: the homepage contains historical fixed content and WordPress-era external dependencies. Article, list, 404 and partial templates are placeholders; this update does not implement those pages.

## Hugo compatibility

The minimum Hugo version is 0.43 (Hugo Pipes was introduced in that release). The homepage now publishes its bundled JavaScript and icon font using Hugo resource URLs instead of referencing files that Hugo did not publish. This also works when `baseURL` includes a subdirectory. The theme's existing visual content is unchanged; external legacy references are outside this compatibility check.

The compatibility smoke test has been run on Hugo 0.43, 0.147.1 Extended and 0.173.0.

## Validate a checkout

With Hugo installed:

```sh
sh scripts/smoke.sh
```

To test another installed version without replacing your default Hugo:

```sh
HUGO_BIN=/path/to/hugo sh scripts/smoke.sh
```

The script creates an isolated temporary site, builds the theme's homepage, and verifies that its local script and font are published with correct URLs for a non-root base URL. It does not test the remaining external WordPress dependencies or the unfinished article/list templates.
