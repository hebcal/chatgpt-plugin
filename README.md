# Hebcal plugin for ChatGPT

This repository holds the files that list [Hebcal](https://www.hebcal.com/) in OpenAI's ChatGPT plugin directory. The plugin connects ChatGPT to Hebcal's public MCP server at https://www.hebcal.com/mcp, which answers Jewish calendar questions: Shabbat and holiday candle-lighting and Havdalah times, zmanim, Jewish holidays in a year, Hebrew and Gregorian date conversion, yahrzeits, the weekly Torah portion and the Daf Yomi page. All tools are read-only, and the server needs no account or sign-in.

## Contents

- `plugin.json`: the plugin manifest, including the directory listing text and the reviewers' test cases.
- `mcp.json`: points to the Hebcal MCP server, with no authentication.
- `assets/logo.png` and `assets/icon.png`: 512x512 logo.
- `Makefile`: builds the ZIP that OpenAI's dashboard accepts.

## Building

```
make check   # validate JSON and look for unfilled placeholders
make         # builds hebcal-chatgpt.zip with plugin.json at the ZIP root
```

Upload the ZIP at https://platform.openai.com/plugins. See OpenAI's [submission guide](https://developers.openai.com/apps-sdk/deploy/submission) for the rest of the review steps.

## Links

- Privacy policy: https://www.hebcal.com/home/privacy-policy
- Terms of use: https://www.hebcal.com/home/terms-of-use
- Support: support@hebcal.com
