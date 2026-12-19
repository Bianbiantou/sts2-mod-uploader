# Steam Workshop Mod

## Directory layout

* workshop.json -- The config describing the Steam workspace mod.

* description.txt -- Optional. The description of your mod. If present, this file is used instead
                     of the "description" field in workshop.json. Useful for long descriptions
                     that are awkward to write as a single JSON string.

* content       -- Where you should place the mod files to be uploaded to Steam Workshop.
                   This should be at least a JSON file, and probably a PCK & DLL.

* previews      -- Optional additional images under 1 MB, added or updated by filename.
                   Missing images are kept unless you pass `--prune-previews` with this
                   directory present. An empty directory with that flag clears all named
                   additional images. An absent directory leaves previews unchanged.

* image.gif or image.png -- Main Workshop thumbnail under 1 MB. Required for new items.
                   GIF takes priority and is sent unchanged, including animation frames.
                   For updates, use `upload -w MyMod --skip-preview` with `mod_id.txt`
                   or `--id` to keep the current thumbnail without either file.
                   Additional images are handled separately.

* README.md     -- This readme document

## `workshop.json` Properties

This describes what gets uploaded to the workshop.

Most properties can be substituted with `null` or removed from the JSON if you wish for them to remain unchanged after the initial upload.

```
{
  "title": "",                -- The title of your mod.
  "description": "",          -- The description. Alternatively, place a description.txt file
                               --   in the workspace directory instead (see above).
  "visibility": "private",    -- The visibility status of the mod. 
                                  Options include: "private", "public", "unlisted", "friends_only".
  "changeNote": "",           -- A note for describing the newest changes you've made to your users.
  "tags": [],                 -- A list of tags to search for your mod by. 
                                 Note: the tag "Tools & APIs" is reserved for mods that function as tools or APIs.
  "dependencies": []          -- A list of mods that your mod depends on.
                                 These should be mod IDs (can be found in the workshop URL).
  "contentDescriptors": []    -- A list of mature content descriptors that apply to your mod.
                                 Options include: "nudity", "frequent_violence", "adult_only",
                                 "gratuitous_nudity", "general_mature"


                              -- The below two seem to have weird behavior but I'm including them
                                 in case Steam fixes it. Prefer updating them on the web instead.
                                 Set to `null` or remove them to say that you support all versions.
  "minBranch": "public-beta"  -- Minimum branch supported by this mod.
  "maxBranch": "public"       -- Maximum branch supported by this mod.
}
```
