"""Compare the archived and maintained receivers with synthetic Android transport and event delivery."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PRODUCTION = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
DONOR = ROOT / "reference/source/com/mimikko/servant/receivers/NetworkReceiver.java"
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
    "android/content/IntentFilter": """public class IntentFilter {public String a;
        public IntentFilter(){} public IntentFilter(String a){this.a=a;}
        public void addAction(String a){this.a=a;}}""",
    "android/content/BroadcastReceiver": """public abstract class BroadcastReceiver {
        public abstract void onReceive(Context app,Intent event);}""",
    "android/net/Network": "public class Network {}",
    "android/net/NetworkInfo": """public class NetworkInfo {
        final int type; NetworkInfo(int type){this.type=type;}
        public int getType(){return type;}
        public String getTypeName(){return type==1?"WIFI":"MOBILE";}
        public boolean isAvailable(){return true;}
        public boolean isConnected(){return true;}
    }""",
    "android/net/wifi/WifiManager": """public class WifiManager {
        public WifiInfo getConnectionInfo(){return new WifiInfo();}
        public static class WifiInfo {public String getSSID(){return "unconfigured-fixture";}}
    }""",
    "android/net/NetworkCapabilities": """public class NetworkCapabilities {
        public static final int TRANSPORT_VPN=4,TRANSPORT_WIFI=1,TRANSPORT_CELLULAR=0;
        public final int mask; public NetworkCapabilities(int m){mask=m;}
        public boolean hasTransport(int t){return (mask & (1<<t))!=0;} }""",
    "android/net/ConnectivityManager": """public class ConnectivityManager {
        public static final String CONNECTIVITY_ACTION="android.net.conn.CONNECTIVITY_CHANGE";
        public int mask=-1,reads; public boolean deny;
        public Network getActiveNetwork(){reads++; if(deny) throw new SecurityException();
            return mask==-1?null:new Network();}
        public NetworkInfo getActiveNetworkInfo(){reads++;
            return mask==1?new NetworkInfo(0):mask==2?new NetworkInfo(1):null;}
        public NetworkCapabilities getNetworkCapabilities(Network n){
            return mask==-2?null:new NetworkCapabilities(mask);}
    }""",
    "android/content/Context": """public class Context {
        public static final int RECEIVER_NOT_EXPORTED=4;
        public final android.net.ConnectivityManager manager=new android.net.ConnectivityManager();
        public BroadcastReceiver receiver; public int add,remove,flags;
        public final java.util.List<String> orders=new java.util.ArrayList<>();
        public Context getApplicationContext(){return this;}
        public <T>T getSystemService(Class<T> cls){return cls.cast(manager);}
        public Object getSystemService(String name){return "connectivity".equals(name)?manager:null;}
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f){return registerReceiver(r,f,0);}
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f,int flags){
            if(receiver!=null||!f.a.equals(manager.CONNECTIVITY_ACTION))throw new AssertionError();
            this.flags=flags; receiver=r; add++; return null;}
        public void unregisterReceiver(BroadcastReceiver r){if(receiver!=r)throw new AssertionError();
            receiver=null; remove++;}
    }""",
    "android/util/Log": "public class Log {public static void i(String tag,String message){}}",
    "com/mimikko/mimikkoui/servant_library/enums/StreamType": """public enum StreamType {
        STREAM_MUSIC; public int getType(){return 3;}
    }""",
    "com/mimikko/mimikkoui/servant_library/utils/b": """public class b {
        public static void doOrder(android.content.Context c,String action,int stream,boolean speak){
            c.orders.add(action);
        }
    }""",
    "com/mimikko/servant/utils/f": """public class f {
        public static f ayX(){return new f();}
        public boolean ayZ(){return false;}
        public boolean azg(){return true;}
        public boolean isMute(){return false;}
    }""",
    "def/beo": """public class beo {
        public static final String cMo="network_yes",cMp="network_no",cMq="wifi_yes",cMr="wifi_no",
                cMs="home_wifi";
    }""",
    "def/bgl": "public class bgl { public static void e(String tag,String action,Exception error){} }",
    "def/bjo": "public class bjo { public static yw gH(android.content.Context c){return new yw();} }",
    "def/yt": """public class yt<T> {
        private T value; yt(T value){this.value=value;}
        public T get(){return value;}
        public java.util.function.Consumer<T> GK(){return next->value=next;}
    }""",
    "def/yw": """public class yw {
        public <T>yt<T> b(String key,T fallback){return new yt<T>(fallback);}
        public yt<String> B(String key,String fallback){return new yt<String>(fallback);}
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
        int baselineReads=c.manager.reads;
        c.receiver.onReceive(c,new Intent("not a topology event"));
        check(Handler.pending==null && c.manager.reads==baselineReads,"arbitrary broadcast was accepted");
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
        int freshReads=c.manager.reads;
        stale.onReceive(c,new Intent(ConnectivityManager.CONNECTIVITY_ACTION)); late.run();
        check(Handler.pending==null && seen.size()==4 && c.manager.reads==freshReads,"stale subscription");
        event(-1); // A real disconnect would be due if a later denied sample did not cancel it.
        Runnable beforeDenial=Handler.pending;
        c.manager.deny=true;event(1);Handler.tick();frame();
        beforeDenial.run();
        check(seen.size()==4 && c.remove==2 && c.add==2 && Handler.pending==null,
                "denied observation did not retire its subscription and earlier pending sample");
    }

    private static List<List<String>> timed(boolean donor, int first, int second, boolean bothDelivered,
            String middle) {
        Context c = new Context();
        c.manager.mask=1; // Registration baselines an existing mobile connection.
        if (donor) new com.mimikko.servant.receivers.NetworkReceiver(c).register(c);
        else new ClassicNetworkInput(c).frame(()->true,a->c.orders.add(a.machineName));
        check(c.orders.isEmpty(),"registration played a cue");
        Intent change = new Intent(ConnectivityManager.CONNECTIVITY_ACTION);
        c.manager.mask=first;
        c.receiver.onReceive(c,change);
        check(Handler.pending!=null && c.orders.isEmpty(),"played before the delay or did not schedule");
        c.manager.mask=second;
        if (bothDelivered) c.receiver.onReceive(c,change);
        Handler.tick();
        check(Handler.pending==null,"deadline reposted the same event");
        List<String> firstTick = new ArrayList<>(c.orders);
        if (!bothDelivered) {
            c.receiver.onReceive(c,change); // Android delivers the second event after the first deadline.
            check(c.orders.equals(firstTick),"second delivery skipped the receiver delay");
            Handler.tick();
        }
        System.out.println(middle + (donor?" donor":" candidate") + " first=" + firstTick + " final=" + c.orders);
        return Arrays.asList(firstTick,c.orders);
    }

    public static void main(String[] a){
        new NetworkProbe().run();
        List<String> wifi=Collections.singletonList("wifi_yes");
        List<List<String>> wifiThenOffline=Arrays.asList(wifi,Arrays.asList("wifi_yes","wifi_no"));
        List<List<String>> wifiThenMobile=Arrays.asList(wifi,Arrays.asList("wifi_yes","network_yes"));
        List<List<String>> latestWifi=Arrays.asList(wifi,wifi);
        check(timed(true,2,-1,false,"NETWORK_LATE_OFFLINE").equals(wifiThenOffline),
                "archived receiver did not keep delivered Wi-Fi until the offline event");
        check(timed(true,2,1,false,"NETWORK_LATE_MOBILE").equals(wifiThenMobile),
                "archived receiver did not keep delivered Wi-Fi until the mobile event");
        check(timed(true,-1,2,true,"NETWORK_COALESCE").equals(latestWifi),
                "archived receiver did not replace an already delivered earlier sample");
        List<List<String>> offline=timed(false,2,-1,false,"NETWORK_LATE_OFFLINE");
        List<List<String>> mobile=timed(false,2,1,false,"NETWORK_LATE_MOBILE");
        List<List<String>> coalesced=timed(false,-1,2,true,"NETWORK_COALESCE");
        check(offline.equals(wifiThenOffline) && mobile.equals(wifiThenMobile) && coalesced.equals(latestWifi),
                "current route stole an earlier delivered Wi-Fi sample or failed to coalesce: "
                        + offline + "/" + mobile + "/" + coalesced);
    }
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
                            str(PRODUCTION / "ClassicNetworkInput.java"), str(DONOR), str(p)], check=True, timeout=30)
            subprocess.run(["java", "-cp", d, "org.mimikko.launcher.companion.NetworkProbe"], check=True, timeout=30)
