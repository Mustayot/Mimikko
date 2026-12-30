"""M115 disconnected receipt store: exact CAS on synthetic SharedPreferences."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
CORE = ROOT / "app/src/main/java/com/android/launcher3"
PROBE = ROOT / "tests/analysis/WidgetPinReceiptStoreProbe.java.in"


class WidgetPinReceiptStoreTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_receipt_store_and_refusal(self):
        doubles = {
            "Context": """package android.content;
                public class Context {
                    public static final int MODE_PRIVATE=0;
                    private final SharedPreferences prefs=new SharedPreferences();
                    public Context getApplicationContext(){return this;}
                    public SharedPreferences getSharedPreferences(String key,int mode){
                        if(!"accepted_widget_pins".equals(key)||mode!=0) throw new AssertionError();
                        return prefs;
                    }
                }""",
            "SharedPreferences": """package android.content;
                import java.util.*;
                public class SharedPreferences {
                    public final Map<String,Object> values=new HashMap<>();
                    public int failures;
                    public int commits;
                    public Map<String,?> getAll(){return new HashMap<>(values);}
                    public Editor edit(){return new Editor();}
                    public class Editor {
                        private final Map<String,Object> writes=new HashMap<>();
                        public Editor putString(String key,String value){writes.put(key,value); return this;}
                        public Editor remove(String key){writes.put(key,null);return this;}
                        public boolean commit(){
                            commits++;
                            writes.forEach((k,v)->{if(v==null) values.remove(k); else values.put(k,v);});
                            if(failures>0){failures--;return false;}
                            return true;
                        }
                    }
                }""",
            "ComponentName": """package android.content;
                public class ComponentName {
                    private final String pkg,cls;
                    private ComponentName(String p,String c){pkg=p;cls=c;}
                    public static ComponentName unflattenFromString(String text){
                        int slash=text.indexOf('/');
                        if(slash<=0||slash==text.length()-1)return null;
                        String p=text.substring(0,slash),c=text.substring(slash+1);
                        return new ComponentName(p,c.startsWith(".")?p+c:c);
                    }
                    public String flattenToString(){return pkg+"/"+cls;}
                }""",
        }
        with tempfile.TemporaryDirectory() as folder:
            sources = []
            for name, code in doubles.items():
                source = Path(folder) / (name + ".java")
                source.write_text(code, encoding="utf-8")
                sources.append(source)
            compiler = ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(compiler + ["-source", "8", "-target", "8", "-d", folder]
                           + sources + [CORE / "WidgetPinDestination.java", CORE / "WidgetPinOwnership.java",
                                        CORE / "WidgetPinReceiptStore.java"], check=True, timeout=30)
            test = Path(folder) / "WidgetPinReceiptStoreProbe.java"
            test.write_bytes(PROBE.read_bytes())
            subprocess.run(compiler + ["-cp", folder, "-d", folder, test], check=True, timeout=30)
            subprocess.run(["java", "-cp", folder,
                            "com.android.launcher3.WidgetPinReceiptStoreProbe"], check=True, timeout=30)
