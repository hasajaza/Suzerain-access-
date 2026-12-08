# Changelog

## 1.2.3
- The Overview panel no longer reads the selected policy or situation twice. Its title becomes visible a moment after its description, so the mod read the text nameless first and then again with its name. It now waits for the title. This happened 13 times in one play session.
- When the mod presses a control itself rather than leaving the key to the game, the debug log now records why, so a press that has no effect can be traced.
- The mod-only download now has its own Install.cmd. It finds the game folder, checks that BepInEx is already there, and copies the mod and the speech files in. It does not install BepInEx: if BepInEx is missing it says so and stops, rather than leaving a half-installed game. Extracting that zip into the game folder by hand still works exactly as before.
- The two downloads now each carry the instructions for themselves. The mod-only package used to ship the shared PLAYER-INSTALL.md, whose first section describes the complete package and tells the reader to copy a folder named files, which only the complete package has. A player reported exactly that confusion. The complete package now ships the instructions too.
- Both installers explain the real cause when they find nothing to copy: the zip was run from inside the zip window, so Windows unpacked only Install.cmd.

## 1.2.2
- Pressing Enter on a button that closes a panel no longer says "no controls. Press F2 to read the text." first. The panel's controls disappear in the same frame the button is pressed, before the next screen appears, so the mod now waits a few frames and reports an empty screen only if it really is still empty. In one play session this spoke 21 times when nothing was wrong.

## 1.2.1
- Recorded the Suzerain 4.0.0 metadata fingerprint, so the game build is now fully verified again instead of only partly.

## 1.2.0
Rebuilt for the Suzerain 4.0.0 update (3 December 2026), which updated the Unity engine and replaced the game's dialogue engine.
- The game moved its data classes (MapTokenData, ReportData, HUDStatData and others) into a new assembly, Suzerain.Data.dll. The mod now references that, plus Suzerain.Runtime.dll and VeinsRuntime.dll. Without this the mod could not start at all.
- The Pixel Crushers dialogue system has been replaced by the game's own Veins engine. Reading game variables (statistic minimums and maximums, and the graph danger line) now goes through VeinsLuaHelper.
- TokenManager.GetOrderedTokenData became GetOrderedTokenDataOnCurrentMap, and GameFlowManager.currentTurn became GetCurrentTurn(); both are used accordingly.
- The game build fingerprints were updated for 4.0.0.
- BepInEx 6.0.0-be.788 still works with the updated game; no BepInEx change is needed.

## 1.1.3
- Selectors say only the option's name ("Hair, selector, Balding"). The "option N" wording is used only when an option has no name at all.

## 1.1.2
- Character customization and other selectors now say which option is chosen, including the starting one: the option's own name when the game has one, otherwise its position ("4 of 9"). Before, a look shown only as a picture was announced with no value at all.

## 1.1.1
- Skip prologue screen: the eight choices are no longer read all at once when the screen opens or after every change. Each choice is read as you move to it, and F7 lists them all with their current answers.

## 1.1.0 (stable)
Same code as 1.0.53, released as the first stable version after play testing. Changes since 1.0.36:
- Map: events start correctly from the map browser; the browser lists only the current map and opens on the waiting event; Ctrl+F6 switches maps; locations give their position and direction from the capital.
- Tabbed panels (Connections, Overview, journal, newspaper) list only the open tab, and choosing a tab moves to its contents.
- Progress, statistics, graphs and demographics are read with real numbers.
- Codex entries open from conversations and from Connections, and closing a panel returns to where it was opened from.
- Many names corrected (icon-only buttons, newspapers, story selection, character customization) and keys made laptop-friendly.

## 1.0.53
- Closing a panel returns the focus to the panel it was opened from, so closing a Codex entry opened from Connections (or from a conversation) goes back there.

## 1.0.52
- Location information: the two arrow buttons are named "Previous location" and "Next location" instead of "Cycle token information".

## 1.0.51
- Tabbed panels (Connections, Overview, journal...) now list only the open tab's contents. The other tabs' entries, which the game keeps alive but switched off, are no longer read as "unavailable" items.
- F2 and line-by-line reading follow the same rule.

## 1.0.50
- Map location actions (events, reports) now start properly: the game's own click method is called, as a mouse click does. Pressing the button alone removed the action without starting it.

## 1.0.48
- Progress: the percentage is now found even when the game's own lists are empty, falling back to how far the bar is filled. F7 lists every project.
- Backspace on a fixed bar explains that it cannot be closed.

## 1.0.47
- Progress: ongoing projects are read with their percentage ("H-3 Highway, 40 percent complete"), and F7 lists them all.
- Status effects everywhere now include their progress percentage.
- Ctrl+6 reaches the remaining bars (progress, your own details, turn cost); Ctrl+3, Ctrl+4 and Ctrl+5 also reach their war equivalents.

## 1.0.46
- Overview and Connections: choosing a category (Economy, Law...) now moves to its Policies / Situations tabs instead of skipping them; choosing one of those moves to its entries.

## 1.0.45
- Choosing any category tab (Overview, Connections, newspaper, journal...) moves straight to its first entry and says how many there are.
- A toggle no longer answers with a bare "selected": its name is included.
- Overview: the selected policy or situation is read automatically when it changes.

## 1.0.44
- Newspaper: the newspaper tabs now come before the articles, and choosing a newspaper moves straight to its first article.

## 1.0.43
- Newspaper tabs are named after the newspaper instead of showing only their unread counter, and the count is spoken as "N unread articles".

## 1.0.42
- Codex entries opened from a conversation now really show that person's article: the game is asked by database name and, if that finds nothing, by title.
- A Codex article is read automatically when it opens, and F7 reads its title and text wherever the focus is.

## 1.0.41
- Opening a person's Codex entry from a conversation now moves the focus into the Codex, and F7 reads the article whenever the Codex is open, even with the conversation still underneath.

## 1.0.40
- Conversations: Enter on a participant's portrait now opens that person's Codex entry (Space continues the dialogue). The result is spoken, including when a person has no entry.

## 1.0.39
- Conversations: Ctrl+Enter on a participant's portrait opens that character's Codex entry; plain Enter always continues the dialogue instead of pressing the portrait.
- F7 reads the whole Codex article.

## 1.0.38
- Statistics are read properly: "Government Budget: minus 7, range minus 20 to 30" instead of repeating the range inside the name and reading an internal variable name as the maximum.
- Empty statistic widgets and "None" placeholders are skipped.

## 1.0.37
- The store and profile overlay of the mobile port is no longer read while the game is loading ("3-day ticket", "Torpor Account", "Panel Title" slider).
- While no game panel is open, only controls that can actually be used are offered, and the mod says the game is still loading.
- The second activation key is now Ctrl+Enter instead of Numpad Enter, so it works on laptop keyboards without a numeric keypad.

## 1.0.33
- JAWS: the cause of JAWS going silent in the game was found. JAWS Sleep Mode was enabled for "Unity Player"; see docs/TROUBLESHOOTING.md for the fix.
- Player package: one complete zip with BepInEx, the mod, the speech files and an installer (Install.cmd) that finds the game folder automatically.
- The automatic JAWS reconnection when returning to the game is now off by default (setting JawsReconnectOnFocus), so "JAWS connected" is no longer spoken after every window switch.

## 1.0.32
- Map browser: each location says its region of the map and, for cities, its direction from the capital.
- Map browser lists only the locations of the map you are on; events on the other map are announced.
- Ctrl+F6 switches between the main map and the world map.
- Shift+F11 switches the speech engine; Ctrl+F9 turns the mod off and on.
- Graphs (such as Economic Stability) are read: values, trend and danger line.
- Ctrl+1 to Ctrl+5 jump to panel kinds; Alt+1 to Alt+9 read single statistics; Alt+0 reads the turn.
- Icon-only buttons and tabs are named from their tooltips, click actions or object names.
- Reports announce "archived"; "new" markers are read everywhere.
- JAWS: verified speech routes (direct, 32-bit bridge, Universal Speech), reconnection, SAPI fallback.
- Conversations: Enter/Space continue, responses first, no double reading.
- Many fixes from play testing: arrow navigation, duplicate announcements, panel detection, Options apply on Backspace.

## 1.0.0
- First release.
