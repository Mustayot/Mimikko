"""Drive the actual Home receiver with synthetic Android transport, clock, and lifecycle events."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PRODUCTION = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
STUBS = {
    "android/os/Looper": "public class Looper {public static Looper getMainLooper(){return new Looper();}}",
    "android/os/Handler": """public class Handler {
        public Handler(Looper looper) {} public static Runnable pending;
        public boolean postDelayed(Runnable r,long ms){if(ms!=500||pending!=null)throw new AssertionError();
            pending=r; return true;}
        public void removeCallbacks(Runnable r){if(pending==r) pending=null;}
        public static void tick(){Runnable r=pending;pending=null;if(r!=null)r.run();}
    }""",
    "android/os/Build": "public class Build { public static class VERSION {public static int SDK_INT=33;} }",
    "android/content/Intent": """public class Intent {private final String a;
        public Intent(String a){this.a=a;}public String getAction(){return a;}}""",
    "android/content/IntentFilter": """public class IntentFilter {public final String a;
        public IntentFilter(String a){this.a=a;}}""",
    "android/content/BroadcastReceiver": """public abstract class BroadcastReceiver {
        public abstract void onReceive(Context app,Intent event);}""",
    "android/net/Network": "public class Network {}",
    "android/net/NetworkCapabilities": """public class NetworkCapabilities {
        public static final int TRANSPORT_VPN=4,TRANSPORT_WIFI=1,TRANSPORT_CELLULAR=0;
        public final int mask; public NetworkCapabilities(int m){mask=m;}
        public boolean hasTransport(int t){return (mask & (1<<t))!=0;} }""",
    "android/net/ConnectivityManager": """public class ConnectivityManager {
        public static final String CONNECTIVITY_ACTION="android.net.conn.CONNECTIVITY_CHANGE";
        public int mask=-1,reads; public boolean deny;
        public Network getActiveNetwork(){reads++; if(deny) throw new SecurityException();
            return mask==-1?null:new Network();}
        public NetworkCapabilities getNetworkCapabilities(Network n){
            return mask==-2?null:new NetworkCapabilities(mask);}
    }""",
    "android/content/Context": """public class Context {
        public static final int RECEIVER_NOT_EXPORTED=4;
        public final android.net.ConnectivityManager manager=new android.net.ConnectivityManager();
        public BroadcastReceiver receiver; public int add,remove,flags;
        public Context getApplicationContext(){return this;}
        public <T>T getSystemService(Class<T> cls){return cls.cast(manager);}
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f){return registerReceiver(r,f,0);}
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f,int flags){
            if(receiver!=null||!f.a.equals(manager.CONNECTIVITY_ACTION))throw new AssertionError();
            this.flags=flags; receiver=r; add++; return null;}
        public void unregisterReceiver(BroadcastReceiver r){if(receiver!=r)throw new AssertionError();
            receiver=null; remove++;}
    }""",
}

PROBE = """
package org.mimikko.launcher.companion;
import android.content.*; import android.os.*; import android.net.*;
import java.util.*; import java.util.function.*;
public class NetworkProbe {
    final Context c = new Context(); final ClassicNetworkInput input=new ClassicNetworkInput(c);
    final List<String> seen=new ArrayList<>(); boolean active=true;
    void frame(){input.frame(()->active,a->seen.add(a.machineName));}
    void event(int mask){c.manager.mask=mask; c.receiver.onReceive(c,new Intent(ConnectivityManager.CONNECTIVITY_ACTION));}
    void settle(int mask){event(mask);Handler.tick();}
    static void check(boolean b,String why){if(!b)throw new AssertionError(why);}
    void run(){
        c.manager.mask=2; frame(); frame();
        check(c.add==1 && c.flags==Context.RECEIVER_NOT_EXPORTED && seen.isEmpty(),"initial Wi-Fi produced a cue or duplicate subscription");
        c.receiver.onReceive(c,new Intent("not a topology event"));
        check(Handler.pending==null,"arbitrary broadcast was accepted");
        event(-1);event(1);Handler.tick(); // bounce directly to mobile
        settle(1);settle(-1);settle(2);settle(-1);
        check(seen.equals(Arrays.asList("network_yes","network_no","wifi_yes","wifi_no")),seen.toString());
        settle(18);settle(2);settle(-2);settle(1);settle(3);settle(-1); // VPN including Wi-Fi, unknown, Wi-Fi + cell
        check(seen.size()==4,"unknown or VPN produced voice");
        event(2);Runnable late=Handler.pending; BroadcastReceiver stale=c.receiver;
        active=false; Handler.tick(); frame();
        check(c.remove==1 && seen.size()==4,"retired window");
        Build.VERSION.SDK_INT=28; active=true; frame();
        check(c.flags==0 && c.add==2 && seen.size()==4,"fresh foreground should only baseline");
        stale.onReceive(c,new Intent(ConnectivityManager.CONNECTIVITY_ACTION)); late.run();
        check(Handler.pending==null && seen.size()==4,"stale subscription");
        event(1);c.manager.deny=true;Handler.tick();frame();
        check(seen.size()==4 && c.remove==2 && c.add==2,"denied observation did not fail closed");
    }
    public static void main(String[] a){new NetworkProbe().run();}
}
"""


class NetworkInputTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_home_transport_and_lifecycle(self):
        with tempfile.TemporaryDirectory() as d:
            out = Path(d)
            files = []
            for symbol, body in STUBS.items():
                path = out / (symbol + ".java")
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text("package " + symbol.rsplit("/", 1)[0].replace("/", ".") + ";\n" + body)
                files.append(str(path))
            p = out / "NetworkProbe.java"
            p.write_text(PROBE)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", d,
                            *files, str(PRODUCTION / "ClassicConnectivity.java"),
                            str(PRODUCTION / "ClassicNetworkInput.java"), str(p)], check=True, timeout=30)
            subprocess.run(["java", "-cp", d, "org.mimikko.launcher.companion.NetworkProbe"], check=True, timeout=30)
