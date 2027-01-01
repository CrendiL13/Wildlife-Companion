import pathlib
import shutil
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parents[1]
source = (root / "scripts/wildlife_companion.luau").read_text(encoding="utf-8")
core = source[:source.index("local makeGame =")]
module = (root / "scripts/lib/wildlife_coats.luau").read_text(encoding="utf-8")
coats = "local registerCoats = (function()\n" + module + "\nend)()\n"
coats += "registerCoats(A,M,V,N,all,has,call,get,same,trace)\n"
fixture = (root / "tests/coat_fixture.luau").read_text(encoding="utf-8")
with tempfile.TemporaryDirectory() as work:
    path = pathlib.Path(work) / "coat_test.luau"
    path.write_text(core + fixture.replace("-- INSERT_COATS", coats), encoding="utf-8")
    subprocess.run([shutil.which("luau") or "lua5.4", str(path)], check=True)
