"""Build the native dart with VISE stream-prop and local material templates."""
import argparse, subprocess, sys
from pathlib import Path
cli=argparse.ArgumentParser()
cli.add_argument('stream_prop',type=Path)
cli.add_argument('donor_dir',type=Path)
cli.add_argument('out',type=Path)
args=cli.parse_args()
dr=args.donor_dir/'Prop_Am_Camera_Action_01a.#dr'
typ=args.donor_dir/'am_electronics.#typ'
for f in [args.stream_prop,dr,typ]:
    if not f.is_file(): cli.error('Missing input '+str(f))
subprocess.run([sys.executable,'-I',args.stream_prop,'--obj',Path(__file__).with_name('wildlife_dart.obj'),
    '--name','wildlife_dart','--out',args.out,'--donor-dr',dr,'--donor-typ',typ,
    '--palette','silver=0,0','rim=0,1','shade=1,1','ruby=4,3','scarlet=4,4','vermilion=4,4','wine=4,3'],check=True)
