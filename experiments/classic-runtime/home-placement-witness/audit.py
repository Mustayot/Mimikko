"""Audit the exact generated P1 pair; no Android account or network access."""
import hashlib
import re
import subprocess
import sys
import zipfile
from pathlib import Path

APP = "org.mimikko.classicplacementprobe"
TEST = APP + ".test"
FILES = {"classic-visual-manifest.txt", "skins/sample/sample.moc",
         "skins/sample/sample.physics.json", "skins/sample/sample.hitarea.json",
         "skins/sample/test/test.model.json", "skins/sample/test/textures/blue.png",
         "skins/sample/test/textures/orange.png", "skins/sample/test/textures/control.png"}

def require(value):
    if not value:
        raise ValueError("Synthetic APK audit rejected")

def audit(out, sdk):
    certs=set()
    for variant in ("A", "B", "bad", "test"):
        path=out/(variant+".apk")
        require(path.is_file() and not path.is_symlink() and 0<path.stat().st_size<10*1024*1024)
        expected={} if variant=="test" else {
            "assets/historical-geometry/"+f: (out/(variant+"-assets")/"historical-geometry"/f).read_bytes()
            for f in FILES}
        if variant!="test":
            expected["assets/witness-variant.txt"]=b"X" if variant=="bad" else variant.encode()
        with zipfile.ZipFile(path) as apk:
            files=[item.filename for item in apk.infolist() if not item.is_dir()]
            require(len(files)==len(set(files)))
            require(set(files)-expected.keys() <= {"AndroidManifest.xml","classes.dex","resources.arsc",
                "META-INF/MANIFEST.MF","META-INF/WITNESS.SF","META-INF/WITNESS.RSA"})
            require({"AndroidManifest.xml","classes.dex"} <= set(files))
            require(all(apk.read(f)==b for f,b in expected.items()))
        badging=subprocess.check_output([sdk/"aapt","dump","badging",path],text=True)
        package=TEST if variant=="test" else APP
        require(re.search(r"^package: name='"+re.escape(package)+r"'",badging,re.M))
        require(not re.search(r"^uses-permission",badging,re.M))
        xml=subprocess.check_output([sdk/"aapt","dump","xmltree",path,"AndroidManifest.xml"],text=True)
        if variant=="test":
            require("E: instrumentation" in xml and 'android.test.InstrumentationTestRunner' in xml
                and re.search(r'targetPackage.*="'+re.escape(APP)+'"',xml))
        else:
            require("E: instrumentation" not in xml)
        sign=subprocess.check_output([sdk/"apksigner","verify","--print-certs",path],text=True)
        digest=re.findall(r"^Signer #1 certificate SHA-256 digest: ([a-fA-F0-9]{64})$",sign,re.M)
        require(len(digest)==1)
        certs.add(digest[0])
        print(f"{variant} package={package} sha256={hashlib.sha256(path.read_bytes()).hexdigest()}",flush=True)
    require(len(certs)==1)
    print("Synthetic app/test pair identities, permissions, asset allowlist and common signer verified")
if __name__=="__main__":
    audit(Path(sys.argv[1]),Path(sys.argv[2]))
