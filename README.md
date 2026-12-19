# Slay the Spire 2 Mod Uploader

## Creating a new mod
1. Double-clicking on the ModUploader.exe file should create a new folder called `NewModWorkspace`.
2. Rename `NewModWorkspace` to whatever you want.
3. Place your mod content in the `content` directory within the workspace. This is what will be uploaded to the Steam workshop.
4. Fill in the details for the `workshop.json` located in your mod's workspace. If the fields are unclear, refer to the other README.md file located in the mod's workspace for descriptions of what each field does. For long descriptions, you can create a `description.txt` file in the workspace instead of using the `description` field in `workshop.json`.
5. Put your main thumbnail in the workspace next to `workshop.json`. Replace the template's `image.png` or add `image.gif`. Keep the file under 1 MB. If both files exist, the GIF takes priority.
6. Open a command line window inside the folder with the ModUploader executable.
7. Run `ModUploader.exe upload -w <workspace-folder>` to upload the mod.

## Updating an existing mod
1. Place your updated mod files inside the `content` directory of the workspace.
2. Optionally fill out the `changeNote` field inside the `workshop.json` file with a description of the changes.
3. Open a command line window inside this folder.
4. Run `ModUploader.exe upload -w <workspace-folder>` to update the mod. The mod ID will be automatically filled from the `mod_id.txt` located in the directory.

### Keeping or replacing the main thumbnail
To keep the current Workshop thumbnail, including an animated GIF, run:

```console
ModUploader.exe upload -w MyMod --skip-preview
```

This skips both local image checks and the call to `SetItemPreview`. It requires an existing item identified by `mod_id.txt` or `--id`. Without an ID, the command stops before creating an item. Content, change notes, tags and dependencies follow the usual upload rules.

To upload an animated thumbnail, save it as `MyMod/image.gif` and run `ModUploader.exe upload -w MyMod` without the flag. The uploader passes the original GIF directly to [Steam](https://partner.steamgames.com/doc/api/ISteamUGC#SetItemPreview) without converting or re-encoding it. To switch back to PNG, remove or rename `image.gif` and provide `image.png`. The console and `mod-uploader.log` report whether the thumbnail was preserved or updated.

### Additional preview images
The optional `previews/` folder is independent of `--skip-preview`. By default, local files update matching images by name or add new images. Missing files keep their Workshop images. Videos are left alone.

To also delete Workshop images missing locally, run `ModUploader.exe upload -w MyMod --prune-previews` with a complete `previews/` folder. **An empty folder with this flag removes all named additional images.** An absent folder leaves all additional previews untouched.

## Checking whether your upload was approved
Uploads are checked before players can download them. See the [rules for Workshop mods](https://megacrit.com/sts2-mod-rules/).
1. Open a command line window inside this folder.
2. Run `ModUploader.exe status -w <workspace-folder>`.

It prints whether the upload is waiting, approved or not approved. If it wasn't approved, it also prints which rule it broke.

When you upload, the uploader saves a file called `uploaded_content.txt` next to `mod_id.txt`. Keep that file. The `status` command needs it to find your upload.

## Reporting Issues
After running the uploader, you should see a file called "mod-uploader.log" appear in the directory. Send this file to the devs along with any info about what you were trying to do.
