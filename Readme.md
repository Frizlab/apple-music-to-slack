# Apple Music to Slack

Update your Slack status with the current song playing via the Music.app.

## Setup

1. Setup the slack app:

   1. Create a new app https://api.slack.com/apps?new_app=1 providing a name and
       selecting the desired Slack Workspace that you’re going to run Apple Music to Slack on;

   2. Under “Add features and functionality” select the “Permissions” section;

   3. Scroll down to "User Token Scopes" and add `users.profile:write`;

   4. Scroll up to the top of the page and click “Install App to Workspace”;

   5. Copy the `OAuth Access Token`; you’ll need it to configure `apple-music-to-slack`;

2. Clone the repo & compile with `swift build -c release`;

3. Configure `apple-music-to-slack`:

   ```sh
   readonly CONF_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/apple-music-to-slack"
   install -d "$CONF_DIR"
   echo 'slack_token = "xoxp-11111-11111-11111-111111111111"' >"$CONF_DIR/settings.toml"
   ```

   To update multiple Slack workspaces, repeat step 1 in each workspace, then list all of the tokens in `settings.toml` instead:

   ```toml
   slack_tokens = [
     "xoxp-11111-11111-11111-111111111111",
     "xoxp-22222-22222-22222-222222222222",
   ]
   ```

4. Run the binary. It uses the token(s) from `settings.toml`.

   Either:

   - Run via shell:

     ```sh
     while true; do
        ./.build/release/apple-music-to-slack
        # Slack rates limit at anything less than 5 requests/second
        sleep 10
     done
     ```

   - Run via `launchd`:

     ```sh
     cp ./.build/release/apple-music-to-slack /usr/local/bin/
     cp me.frizlab.apple-music-to-slack.plist ~/Library/LaunchAgents
     launchctl bootstrap "gui/$UID" ~/Library/LaunchAgents/me.frizlab.apple-music-to-slack.plist

     # To disable the launchd job
     launchctl bootout "gui/$UID" ~/Library/LaunchAgents/me.frizlab.apple-music-to-slack.plist
     ```

4.  Success! 🎶

> [!NOTE]  
> `apple-music-to-slack` also supports getting the slack token
   through the `AMTS_SLACK_TOKEN` environment variable or
   directly using the `--slack-token` parameter (not recommended).
  The `--slack-token` parameter has the highest priority, then the environment variable is used and finally the config file.
  Both the parameter and the environment variable accept a single token, and override all of the tokens in the config file.

## Prior Art

- <https://github.com/sbdchd/apple-music-to-slack>
- <https://github.com/ocxo/slacktunes>
- <https://github.com/josegonzalez/python-slack-tunes>
