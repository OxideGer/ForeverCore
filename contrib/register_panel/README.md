# Register Panel media

Copy the entire `panel-web` folder to the server and set `RegisterPanel.WebRoot` to its absolute path. Leave `RegisterPanel.Background.Hourly = 1` enabled. Restart the updated worldserver or use `.reload config` if it is already running with the new module. Refresh existing tabs after changing the installed files.

The pack contains eight muted 10-second H.264 loops and matching JPEG posters, plus a logo and favicon. These files are optional and are never embedded in the worldserver. The backgrounds are AI-assisted interpretations of the locations. The artwork and branding are unofficial. Check usage rights before publishing or substituting assets.

To use one scene permanently, copy its `background.mp4` and `background.jpg` directly into WebRoot and set `RegisterPanel.Background.Hourly = 0`. The top-level single video takes precedence over a top-level image.

See the [module README](../../src/modules/RegisterPanel/README.md#hourly-backgrounds) for the schedule and fallback behavior.
