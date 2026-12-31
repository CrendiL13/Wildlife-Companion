# Wildlife Companion 1.0.2b

Release for single-player GTA VI 1.0.2.1 with VODKA/VISE 1.2.1 and Phone-kit 0.3.0.

The phone home screen loads counts and balance in one request. Open a section to load profiles. Idle home screens no longer poll. For performance reports, include the lines containing `phone home`, `phone slow` and `perf hitch` from vise.log.

## Wildlife Laird 350

In free roam, buy the tranquilizer rifle for **$500** from **iFruit → Wildlife → Shop**. The purchase is saved for the active character. The mod does not list the custom rifle at Ammu-Nation. Wait for **Owned** in Wildlife → Inventory and check the game's weapon inventory. If delivery fails, free a slot and choose **Claim** without another charge.

Select the custom Wildlife rifle with standard Laird 350 ammunition. Aim with RMB, shoot with LMB, then approach an eligible sedated animal and press Ctrl+T within 60 seconds. People are excluded. The stock rifle keeps its original behavior. Keep the mod loaded while using the custom item and restart the game fully after updating.

## Install or update

**1.0.2b** uses numeric build **1.0.9** for update comparisons and Keystone. It upgrades 1.0.2a and the 1.0.6 and 1.0.7 branches. Start UPDATE.bat and any new WATCH-UPDATES session from the new extracted folder. Future lettered releases must increase the numeric `updateVersion` in mod.json.

1. Close GTA, the Runner, and WATCH-UPDATES. Back up the installed version and `scripts/.data/wildlife_companion.json`.
2. Extract the ZIP outside the Runner. For an existing installation, run `UPDATE.bat` from the extracted folder. For a first installation, run `INSTALL.bat`. Add `-CheckOnly` to either command for a dry run. Select the Runner folder that contains `vise.ini` and `vise_core.dll`.
3. Start GTA, wait for the world to load, and open iFruit → Wildlife. New profiles start in English. Use **Settings → Language** to choose English or Russian. Existing profiles keep their saved language.

For a rollback, close the Runner, run `UNINSTALL.bat`, and install the earlier ZIP. The uninstaller leaves your Wildlife data in place. Restore a backup only if you intend to revert subsequent progress.

## In-game controls

- **Tame:** Buy treats in Wildlife → Shop and set the preferred treat in **Choose treat**. Approach a supported animal within 3 m and press **Ctrl+T**. The attempt consumes one compatible treat from Wildlife's supplies.
- **Companion wheel:** Hold **G**, select a companion with **Page Up / Page Down**, press **1–9**, and release **G**. The wheel labels show the commands.
- **Fetch a duffle:** Buy the companion's bag carrying upgrade, wear an empty in-game duffle for at least one second, and drop it in the game's normal way. Stay within 12 m of the bag. Select a nearby companion, use **G + 7**, then release **G**. Use **G + 8** to return the bag. Test with an empty bag before trying valuables.
- **Car rides:** With a supported small companion following you, enter a stopped car with a free passenger seat. Stop before exiting so the companion can get out.
- **Character skills:** Level-ups cost 100, 150, 200, and 250 XP. Existing levels and relative progress carry forward.

If the bag command fails, keep the bag visible on the ground and send the relevant `bag` lines from `vise.log` with the pet model and the distance to the bag.

### Visible transport and carrying

Board a stopped car with your companion nearby and following. Supported small and medium animals use a free passenger seat anchor. If no seat works, the pet stays outside and retries nearby at a stop. Approach within 2.5 m, hold **G**, select the pet with **PgUp/PgDn**, press **9** and release **G**. Repeat to put the pet down, or open the phone. The carry pose fits both arms to the pet. The seat pose folds the legs and raises the chest. Dogs use measured toe positions when available, with an independent wrist or ankle fallback for each paw. The mod limits the back angle to foreleg reach, estimates headroom from vehicle bounds, and corrects sustained drift during travel. These use VISE skeletal overrides. If a rig cannot be measured, the card shows that only the attachment is active. Check `pose applied` or `pose unavailable` in vise.log.

To enable visible transport for a large pet that fits, drive a Bison, Bobcat XL, Caracara 4x4 or Sandking with an open bed. Park, stand in the center of the bed and select **Mark pickup bed** in Wildlife settings, then get back in with your companion nearby. The position is kept for that vehicle in the current session. Wildlife reports hidden transport separately for pets outside the cabin list.

In `vise.log`, `seat fit` reports the number of usable toe landmarks (0–4). In `dog check`, `head_margin` is the estimated clearance in metres. A negative value means the head joint exceeds the height estimate. `paw_error` lists vertical offsets in metres, ordered left front, left rear, right front, right rear. Positive values mean the paw is above its target. A question mark means the measurement was unavailable.

For a transport issue, send the matching lines from `vise.log`. Methods `seat`, `bed`, and `carry` confirm a visible attachment. Method `hidden` records fallback transport. Attach failures include the anchor, offset and position error when available.

Purchases use cash first, then BuckMe for the difference. If the bank is unavailable, only cash counts.

Settings → Pet name tags hides or shows names above pets. Map markers and the G wheel stay visible.

Story missions and cutscenes send companions home. Carried bags are dropped nearby. Recall manually with G + 1 afterwards.

Nearby land pets in Follow mode respond to health loss attributed to a shooting or melee NPC. Stay disables automatic defense.

An accepted companion command plays a distinct whistle for that command at the player’s location.

Large land pets require a supported truck, cargo van or pickup, such as the Benson, Mule, Speedo or Bison. Small and medium pets can also travel in passenger cars.

### Offline seat tests

Run `python3 tests/test_seat.py` with the Luau CLI or Lua 5.4 on PATH. The fixture runs the production pose and attachment functions against synthetic skeletons and mocked natives. Check real headroom, paw contact, and animation in GTA separately.
