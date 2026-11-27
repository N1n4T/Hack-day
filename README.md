# Craft Stash

An iPhone app for keeping track of craft supplies: what you own, where it's kept, and what you need.

So far the app imports a timholtz.com inventory email, lets you browse and search it, and lets you set up storage and put things away:

- **Stash** tab: search by name, code, brand or theme; browse by category; switch between an image grid and rows.
- **Item page**: image, name, where it's kept, quantity, details and a link to the product page.
- **Add** tab: Tim Holtz import from the `.eml` file.
- **To do** tab: items that need a location or a details check.
- **Storage** tab: rooms, then furniture built in one go (e.g. a wardrobe with 4 shelves of 3 boxes and 4 drawers), each place with a label code such as `CR-W1-S2-B3`. Open any container to see what's there or put items away.
- **Put away or move**: from a container, tick items from Needs a location; from an item's page, move some or all of it elsewhere.

Images are web links, not copies, so they need a connection to show.

## Setting up on a Mac (one time)

You need Xcode, from the Mac App Store. Open it once after installing so it can finish setting up.

1. **Get the code with GitHub Desktop** (free, from desktop.github.com). Sign in to GitHub, then File > Clone Repository, pick `N1n4T/Hack-day` and click Clone. Then use the Current Branch menu at the top to switch to `claude/sharp-hamilton-ugp0k2`.

2. **Create the Xcode project.** In Xcode: File > New > Project > iOS > App, then Next.
   - Product Name: `CraftStash`
   - Interface: SwiftUI, Language: Swift, Storage: None, Testing System: None
   - Click Next, choose the `hack-day` folder from step 1, untick "Create Git repository", and click Create.

3. **Remove the two template files.** In the left-hand list, select `ContentView.swift` and `CraftStashApp.swift` under the `CraftStash` folder, press Delete and choose Move to Trash. (The app's own versions are in `CraftStashSources`.)

4. **Add the app's code.** Drag the `CraftStashSources` folder from Finder onto the `CraftStash` folder in Xcode's left-hand list. In the dialog:
   - Action: **Reference files in place** (in older Xcode versions, untick "Copy items if needed"). This matters: a copy would not pick up future updates.
   - Groups: **Create folders**
   - Targets: tick `CraftStash`
   - Click Finish.

5. **Run it.** At the top of the Xcode window, pick an iPhone simulator (for example iPhone 16), then press the Run button (or Command-R).

## Trying the import in the simulator

1. Drag your `.eml` file from Finder onto the simulator window. It should offer to save it to Files; save it to On My iPhone.
2. In the app: Add > Import Tim Holtz inventory, then pick the file.

## Getting updates

In GitHub Desktop, click **Fetch origin**, then **Pull origin**. Then press Run again in Xcode.
