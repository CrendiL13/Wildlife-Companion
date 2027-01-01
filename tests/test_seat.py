import pathlib
import shutil
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parents[1]
source = (root / "scripts/wildlife_companion.luau").read_text(encoding="utf-8")
pose = source[source.index(" local Posture=(function()"):source.index(" function A.releaseAttachedRide(")]
test = (root / "tests/seat_fixture.luau").read_text(encoding="utf-8")
transport = source[source.index(" function A.releaseAttachedRide("):source.index(" local function bedFits(")]
assert test.count("-- INSERT_TRANSPORT") == 1
test = test.replace("-- INSERT_TRANSPORT", transport)
verify = source[source.index(" local function verifyTransport("):source.index(" local function rideWithOwner(")]
assert test.count("-- INSERT_VERIFY") == 1
test = test.replace("-- INSERT_VERIFY", verify)
assert test.count("-- INSERT_POSTURE") == 1
with tempfile.TemporaryDirectory() as work:
    path = pathlib.Path(work) / "seat_test.luau"
    path.write_text(test.replace("-- INSERT_POSTURE", pose), encoding="utf-8")
    subprocess.run([shutil.which("luau") or "lua5.4", str(path)], check=True)
