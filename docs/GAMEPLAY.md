# Campaign and Interior Design

The penguin loading screen opens the animated title. Press **Play** to begin level 1. After your first win, Play opens the scrolling level map. Progress, stars and best scores are stored under the existing original-campaign keys.

## Screens and backgrounds

| Screen | Source from the supplied Android v2.3 game |
| --- | --- |
| Loading | `Resources/dialog/SplashScene.csb` uses `images/background/loading.jpg` and its own progress bar. |
| Title | `Classes/MainMenuScene.cpp` plays the Spine cover in `Resources/spine/fengmian_logo.*`. The Play button comes from `Resources/dialog/FirstScene_0.csb`. |
| Map | `Resources/dialog/LevelSelectScene.csb` supplies the base, four scrolling sections and their level-marker positions. |
| Board | `Classes/GameScene.cpp` loads `Resources/dialog/GameScene.csb`. `gameUI::boardBackground` selects the backdrop using the source level number. |
| Tutorial and results | The hand, instructions, pause, win and loss panels use the corresponding Cocos Studio files under `Resources/dialog/`. |

## Play the campaign

Swipe between adjacent gems or tap two neighboring gems. Level 1 opens with the authored 7 × 7 board, 18 moves and a goal of 20 blue pieces. The hand demonstrates the first swap. Follow the gesture or skip the instruction. The three star thresholds are 20,000, 30,000 and 40,000 points.

A valid swap can set off several matches. Four in a line produces a rocket in the color of those gems. Match the rocket with its color to clear the row or column it points along. Tap it to see which direction it clears. A T or L produces a bomb, and five in a line produces a rainbow. Swapping adjacent special pieces combines their effects. Later boards introduce portals, boxes, jars, bears, ice and cages, covered items, floors to paint, and pieces to deliver to marked exits. Goal counters update as pieces are collected. The result is decided once the board settles, so a final-move cascade can win.

When a line firework reaches another one, the second fires along its own row or column. Each rocket fires once per wave. Crossing lines credit a shared tile once. The gold trim follows the playable cells, including openings in the board.

![A horizontal red firework triggering a vertical gold firework](IAQ-fireworks.png)

After a move-limited win, the penguin rides in as existing power-ups fire. Each unused move sends a star from the counter to the board and charges one new power-up. Rockets clear their lines, bombs clear their neighbors, and the resulting cascades add to the score. Skip opens the same result with the same rewards.

The Android debug build with `-PbonusPreview` installs as **Ice Adventure Quest - Rocket Preview** alongside the house preview. To copy the house preview's progress on Windows, install the new APK, connect the device with ADB, and run `transfer-interior-preview.cmd /bonus` before opening the new game.

The arc around the move counter fills with score. At each of the level’s three thresholds a star lights up. The victory screen collects the earned stars after the remaining-move bonus. Build the separate **Stars & Boosters** Android preview with `-PstarsPreview`. To bring a Rocket Preview save into it, install both APKs and run `transfer-interior-preview.cmd /stars` before starting the new preview.

The repository includes all 3,380 numbered definitions from the supplied resources. The trail map unlocks the next **enabled** definition and displays its original number. Main levels 1–82 are playable in sequence. Level 39 introduces four flying planes. When a plane fires, it hits its neighbors and flies to a target.

| Original folder | Definitions included | Enabled in the map |
| --- | ---: | ---: |
| `Resources/level` | 3,000 | 945 |
| `Resources/level2` | 80 | 1 |
| `Resources/level3` | 300 | 5 |
| **Total** | **3,380** | **951** |

The enabled levels use the supplied layouts, goals, move limits, color weights and score thresholds. The 2,429 other definitions need additional piece behavior, secondary layers, directional or conveyor cells, or linked boards. The reference for the recovered rules was the supplied Android game version 2.3. The goal classifier, ordered collection, result ordering and star comparisons come from its compiled rules. Match combinations, plane target selection and combinations, refill, shuffle, obstacle damage and some score awards are reconstructed.

## Map rewards, shop and pets

Open the map from the pause menu or from the title after clearing level 1. The map keeps your scroll position when you close a feature.

| Button | What you can do |
| --- | --- |
| Interior Design | Swipe through the circular room previews and tap the center to enter. Locked rooms show the level to clear. |
| Daily bonus | Starting at level 5, claim once per local calendar day. The seven days give 100 coins, a hammer, a stripe, 300 coins, a bomb, a rainbow and 500 coins. Today’s prize is visible while future gifts stay wrapped. After collection a check appears and the button counts down to local midnight. Missing a day restarts the sequence. |
| Watch Video | Disabled in the SDK 30 Android build. |
| Shop | Buy food, soap and board boosters with earned coins under **Supplies**. The two one-time Play bundles include gold plus hammers, stripes and bombs. The coin counter’s **+** opens the six coin packs. |
| Pets | Open the pet room at level 6. The other four penguins open at map levels 31, 61, 91 and 121. Feed and wash them to earn smiles. Leveling up unlocks additional headwear. Tap the dress button to cycle accessories. |

### Interior Design

Select **Interior Design** above Pets on the campaign map. Swipe the circular previews or tap the arrows, then tap the center to enter. The house plan and shop show a blurred gray background. Your room stays sharp while you arrange furniture.

The lounge starts with one wooden chair. Each new room opens empty. Clear levels 10, 20, 30, 40, 50 and 60 to unlock My Bedroom, Right Lounge, Kitchen, Bathroom, Dining Room and Study Room in that order. Existing campaign wins count. The separate Pets button keeps its own level requirement.

**Next up** suggests a purchase based on what you already have. In My Bedroom it suggests wallpaper, then a wardrobe, then a bed. Choose a different order any time. Tap a wall or open **Furniture shop** to browse. Wallpapers cost 24 to 120 coins and the original wall is free. The shop has 50 pieces with different shapes, materials and prices. Classic and Mint are available from the start. Atelier opens at map level 5 and select pieces offer Luxe at map level 10.

Find **Chandelier** (from 120 coins) and **Wall TV** (from 150 coins) on the first page of **Recommended** or **All furniture**. Tap either item to preview three designs. Drag the chandelier left or right along the ceiling. Each room holds one chandelier, and storing or selling it restores the original lighting. The TV mounts on a free wall and works without a TV console.

Tap a card to preview the piece or drag it into the room. Move it up the floor to place it farther away. Nearby edges snap into alignment when space allows. Rugs fit under furniture. Drag artwork onto the back or side walls. A red outline means the position is blocked. Each room holds up to 24 pieces.

Tap a piece and choose **Arrange** to resize, flip, rotate, copy or put it away. Dragging an existing piece saves its new position when you release it in a valid spot. Close the popup and tap **Undo** to reverse a move. Choose **In room** and **Next** to reach pieces outside the camera view. Tap empty space, the close button or Android Back to discard an unconfirmed preview.

**Buy & use** charges once per piece and finish. You can place more copies in any room at no extra cost. Undoing a placement keeps the purchase. To sell, open **Furniture shop** and **My items**, or select a purchased piece in the room. **Sell** shows how many copies will be removed across all rooms and the refund before you confirm. A sale refunds half the original purchase price once, rounded down for older odd prices. Selling clears the room undo histories. Free pieces and wallpaper cannot be sold.

In **Room styles**, choose **Keep my layout** to change only the theme. **Furnished layout** previews a complete design and quotes the cost of any missing items. Both keep your wallpaper. When loading older saves, the game replaces untouched starter layouts with the sparse rooms and keeps custom layouts and purchases.

Tap **Photo** to save a PNG of the front view without menus or controls. Windows and Android 10 or newer use **Pictures/IAQ**. On Android 6 through 9, the folder is `Android/data/com.iceadventurequest.frosttrail/files/Pictures/IAQ`. Copy those photos elsewhere before uninstalling the app.

Maintainers can add rooms, import furniture and set finish prices in the offline desktop editor. Open `edit-house.cmd` in the project folder. [Playhouse Studio guide](../tools/house/README.md).

The distributed Winter Village preview installs alongside the 1.7.0 preview. On Windows, install both APKs on the same Android device or emulator, then run `transfer-interior-preview.cmd` before playing the new preview. It copies the level preferences and wallet (including all four layouts) over ADB and checks the copied bytes. It stops if the destination already has a save.

A new wallet starts with 1,000 coins, three hammers, one cross blast, three bombs and one rainbow. The four buttons beside the penguin show your saved counts. After the tutorial, tap a button and then a tile. The hammer clears its target on the frame of impact. The cross clears the row and column, the bomb hits a 3 × 3 area and the rainbow clears a color. Using one costs no move. Tap an empty slot to buy one use for 100 game coins. The purchase screen shows the price before you spend. Pet supplies, the smile meter and equipped headwear are saved between sessions. Supply prices and pet-care gains are reconstruction choices.

### Play Billing

To test paid items on Google Play, configure the app package `com.iceadventurequest.frosttrail`, copy its base64 licensing public key into the Gradle property `playBillingPublicKey`, and activate these one-time products in Play Console. Provide a backwards-compatible **Buy** option for each. Prices come from Play in the player’s currency.

| Play products | Contents |
| --- | --- |
| `pay_gems500`, `pay_gems2800`, `pay_gems6000`, `pay_gems20000`, `pay_gems40000`, `pay_gems100000` | Repeatable coin packs in the amounts shown in their IDs |
| `pay_onetime_1` | 500 coins and one of each of the first three boosters |
| `pay_onetime_2` | 2,800 coins and five of each of the first three boosters |

This implementation verifies Play signatures locally and records the purchase token with its reward before acknowledging or consuming it. A publisher backend can add server-side verification and cross-device wallet sync. The coin-priced supplies shop works offline on Android and Windows.

## Edit the game

| File or directory | Purpose |
| --- | --- |
| `Classes/LevelRules.cpp` | Original target classifier, ordered goal credit, turn limits, end conditions and star thresholds |
| `Classes/OriginalLevel.cpp` | Decode the original packed level files and identify supported mechanics |
| `Classes/OriginalBoard.cpp` | Opening layouts, blockers, floor layers, gravity, portals and deliveries |
| `Classes/Puzzle.cpp` | Legal swaps, match grouping, combinations, cascades, refills, shuffling and score |
| `Resources/original-index.txt` | Enabled paths in campaign order. A path identifies a stage across folders with overlapping numbers. |
| `Resources/campaign.json` | Prototype board data retained for the standalone regression tests |
| `Classes/GameScene.cpp` | Board drawing, controls, hints, animations and result display |
| `Classes/MainMenuScene.cpp` and `Classes/Interface.cpp` | Animated title, scrolling level map, progress storage, fonts, audio and translations |
| `Resources/art`, `Resources/music` and `Resources/text` | Individual assets and English, Japanese, Simplified Chinese and Traditional Chinese UI strings |

After adding a mechanic, update the decoder and gameplay together. The `index_original` tool reads one asset path per line from standard input and prints the enabled paths to standard output. Run it from the project root. Order the input by folder and then numeric level number. Omission reasons are printed to standard error. The game loads the index at startup.
