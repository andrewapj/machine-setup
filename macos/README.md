# Mac setup

Follow the [setup instructions](../README.md#set-up-a-mac). If you downloaded a ZIP,
extract the entire repository and run `./setup.sh` from its root.

## What setup installs

The root installer runs [macos/setup.sh](setup.sh) to install or upgrade packages from
the [Brewfile](Brewfile).

The root installer then copies [Mac scripts](scripts/) and [shared scripts](../shared/scripts/)
to `~/.local/bin/` without their `.sh` extensions, and [skills](../skills/) to
`~/.config/opencode/skills/`. Installing these files requires no `sudo`.

## Restore settings and sign in

1. Run `rclone config`, create a remote named `b2plain` using the Backblaze B2
   backend, and enter your application key ID and application key.
2. Close applications whose preferences you're restoring. Replace `your-bucket`
   with your B2 bucket name. Preview the copy, then run it without `--dry-run`:

   ```sh
   rclone copy b2plain:your-bucket/macos "$HOME" --dry-run -v
   rclone copy b2plain:your-bucket/macos "$HOME" --progress
   ```

   The `macos` backup stores paths relative to your home directory. `copy` can
   overwrite matching files but leaves unrelated local files in place.
3. Open a new terminal. The restored `~/.zshrc` adds `~/.local/bin` to `PATH` and
   defines `java-version`. Run `gh-login` to configure GitHub access over HTTPS.
   If `~/.zshrc` isn't available yet, run `~/.local/bin/gh-login` directly.
4. Sign in to Google Drive and configure it to sync your files to `~/GDrive`.
   Sign in to OpenCode and any other applications you use.

## Back up the Mac

Run `backup` to back up Google Drive and Mac settings. To include Google Takeout,
pass the path to the directory containing your export: `backup "/path/to/Takeout"`.

Check that the local folders are fully populated first:
**mirroring deletes destination-only files**.

The [backup script](scripts/backup.sh) uses three directories in the B2 bucket:

- `drive/` mirrors `~/GDrive`.
- `macos/` receives copies of `~/.zshrc`, `~/.gitconfig`, Ghostty configuration,
  OpenCode instructions and settings, and Zed settings and themes. Files removed
  locally can still exist in this backup.
- `takeout/` mirrors the optional Takeout directory last.

The settings restore only needs `macos/`. Use `drive/` and `takeout/` separately
if you need to recover those files.

## Manage packages

Edit the `Brewfile` to change the package list. From the repository root, check or install
packages independently of scripts and skills:

```sh
brew bundle check --file=macos/Brewfile
brew bundle install --verbose --file=macos/Brewfile
```
