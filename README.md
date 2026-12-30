# Wildlife Companion 1.0.1

Release for single-player GTA VI 1.0.2.1 with VODKA/VISE 1.2.1 and Phone-kit 0.3.0.

## Install or update

1. Close GTA, the Runner, and WATCH-UPDATES. Back up the installed version and `scripts/.data/wildlife_companion.json`.
2. Extract the ZIP outside the Runner. For an existing installation, run `UPDATE.bat` from the extracted folder. For a first installation, run `INSTALL.bat`. Add `-CheckOnly` to either command for a dry run. Select the Runner folder that contains `vise.ini` and `vise_core.dll`.
3. Start GTA, wait for the world to load, and open iFruit → Wildlife. New profiles start in English. Use **Settings → Language** to choose English or Russian. Existing profiles keep their saved language.

For a rollback, close the Runner, run `UNINSTALL.bat`, and install the earlier ZIP. The uninstaller leaves your Wildlife data in place. Restore a backup only if you intend to revert subsequent progress.

## In-game controls

- **Tame:** Buy treats in Wildlife → Shop and set the preferred treat in **Choose treat**. Approach a supported animal within 3 m and press **Ctrl+T**. The attempt consumes one compatible treat from Wildlife's supplies.
- **Companion wheel:** Hold **G**, select a companion with **Page Up / Page Down**, press **1–8**, and release **G**. The wheel labels show the commands.
- **Fetch a duffle:** Buy the companion's bag carrying upgrade, wear an empty in-game duffle for at least one second, and drop it in the game's normal way. Stay within 12 m of the bag. Select a nearby companion, use **G + 7**, then release **G**. Use **G + 8** to return the bag. Test with an empty bag before trying valuables.
- **Car rides:** With a supported small companion following you, enter a stopped car with a free passenger seat. Stop before exiting so the companion can get out.
- **Character skills:** Level-ups cost 100, 150, 200, and 250 XP. Existing levels and relative progress carry forward.

If the bag command fails, keep the bag visible on the ground and send the relevant `bag` lines from `vise.log` with the pet model and the distance to the bag.

If a companion does not board, check the `ride` lines in `vise.log`. `requested` means the game was asked to place the pet in a free passenger seat. `confirmed` means the seat check found the pet there.

For a boarding problem, send both `method=warp` and `method=set` log lines if present. The second method runs only when the first did not seat the pet and the seat is still free.

If normal seating fails, a dog or cat can ride using a visual attachment at a free passenger seat with a usable vehicle bone. The game still sees the real seat as free. A stop with ground next to the car is required to detach and place the pet outside. Check `method=attach` in the ride log during testing.
Land companions can use experimental hidden transport when seating and visual attachment are unavailable. Board a stopped car with a nearby companion set to Follow. On exit, the companion reappears near the car or at the last usable ground position. Look for method=hidden in vise.log.

Purchases use cash first, then BuckMe for the difference. If the bank is unavailable, only cash counts.

Settings → Pet name tags hides or shows names above pets. Map markers and the G wheel stay visible.

Story missions and cutscenes send companions home. Carried bags are dropped nearby. Recall manually with G + 1 afterwards.

Nearby land pets in Follow mode respond to health loss attributed to a shooting or melee NPC. Stay disables automatic defense.

An accepted companion command plays a distinct whistle for that command at the player’s location.

Large land pets require a supported truck, cargo van or pickup, such as the Benson, Mule, Speedo or Bison. Small and medium pets can also travel in passenger cars.
