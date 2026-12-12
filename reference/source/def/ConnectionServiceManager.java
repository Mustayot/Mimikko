/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ard
 * 原始类名 : ConnectionServiceManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ard.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.IBinder;
import android.text.TextUtils;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import def.ILocationProviderService;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* compiled from: ConnectionServiceManager.java */
/* loaded from: classes3.dex */
public class ConnectionServiceManager {
    private String a;
    private Context b;
    private boolean c = true;
    private asp bEr = null;
    private ServiceConnection bEs = null;
    private ServiceConnection bEt = null;
    private ServiceConnection bEu = null;
    private Intent bEv = new Intent();
    private String i = "com.autonavi.minimap";
    private String j = "com.amap.api.service.AMapService";
    private String k = "com.autonavi.minimap.LBSConnectionService";
    private boolean l = false;
    private boolean m = false;
    private boolean n = false;
    private a bEw = null;
    private String p = "invaid type";
    private String q = "empty appkey";
    private String r = "refused";
    private String s = com.alipay.sdk.util.e.a;

    /* compiled from: APS.java */
    public interface R {
        final /* synthetic */ arc bEq;

        default a(arc arcVar) {
            this.bEq = arcVar;
        }

        default void a(int i) {
            this.bEq.b = i;
        }
    }

    ard(Context context) {
        this.a = null;
        this.b = null;
        this.b = context;
        try {
            this.a = asw.a(arn.a(asr.f(context).getBytes("UTF-8"), "MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCEYwdO3V2ANrhApjqyk7X8FH5AEaWly58kP9IDAhMqwtIbmcJrUK9oO9Afh3KZnOlDtjiowy733YqpLRO7WBvdbW/c4Dz/d3dy/m+6HMqxaak+GQQRHw/VPdKciaZ3eIZp4MWOyIQwiFSQvPTAo/Na8hV4SgBZHB3lGFw0yu+BmG+h32eIE6p4Y8EDCn+G+yzekX+taMrWTQIysledrygZSGPv1ukbdFDnH/xZEI0dCr9pZT+AZQl3o9a2aMyuRrHM0oupXKKiYl69Y8fKh1Tyd752rF6LrR5uOb9aOfXt18hb+3YL5P9rQ+ZRYbyHYFaxzBPA2jLq0KUQ+Dmg7YhAgMBAAECggEAL9pj0lF3BUHwtssNKdf42QZJMD0BKuDcdZrLV9ifs0f54EJY5enzKw8j76MpdV8N5QVkNX4/BZR0bs9uJogh31oHFs5EXeWbb7V8P7bRrxpNnSAijGBWwscQsyqymf48YlcL28949ujnjoEz3jQjgWOyYnrCgpVhphrQbCGmB5TcZnTFvHfozt/0tzuMj5na5lRnkD0kYXgr0x/SRZcPoCybSpc3t/B/9MAAboGaV/QQkTotr7VOuJfaPRjvg8rzyPzavo3evxsjXj7vDXbN4w0cbk/Uqn2JtvPQ8HoysmF2HdYvILZibvJmWH1hA58b4sn5s6AqFRjMOL7rHdD+gQKBgQD+IzoofmZK5tTxgO9sWsG71IUeshQP9fe159jKCehk1RfuIqqbRP0UcxJiw4eNjHs4zU0HeRL3iF5XfUs0FQanO/pp6YL1xgVdfQlDdTdk6KFHJ0sUJapnJn1S2k7IKfRKE1+rkofSXMYUTsgHF1fDp+gxy4yUMY+h9O+JlKVKOwKBgQDDfaDIblaSm+B0lyG//wFPynAeGd0Q8wcMZbQQ/LWMJZhMZ7fyUZ+A6eL/jB53a2tgnaw2rXBpMe1qu8uSpym2plU0fkgLAnVugS5+KRhOkUHyorcbpVZbs5azf7GlTydR5dI1PHF3Bncemoa6IsEvumHWgQbVyTTz/O9mlFafUwKBgQCvDebms8KUf5JY1F6XfaCLWGVl8nZdVCmQFKbA7Lg2lI5KS3jHQWsupeEZRORffU/3nXsc1apZ9YY+r6CYvI77rRXd1KqPzxos/o7d96TzjkZhc9CEjTlmmh2jb5rqx/Ns/xFcZq/GGH+cx3ODZvHeZQ9NFY+9GLJ+dfB2DX0ZtwKBgQC+9/lZ8telbpqMqpqwqRaJ8LMn5JIdHZu0E6IcuhFLr+ogMW3zTKMpVtGGXEXi2M/TWRPDchiO2tQX4Q5T2/KW19QCbJ5KCwPWiGF3owN4tNOciDGh0xkSidRc0xAh8bnyejSoBry8zlcNUVztdkgMLOGonvCjZWPSOTNQnPYluwKBgCV+WVftpTk3l+OfAJTaXEPNYdh7+WQjzxZKjUaDzx80Ts7hRo2U+EQT7FBjQQNqmmDnWtujo5p1YmJC0FT3n1CVa7g901pb3b0RcOziYWAoJi0/+kLyeo6XBhuLeZ7h90S70GGh1o0V/j/9N1jb5DCL4xKkvdYePPTSTku0BM+n"));
        } catch (Throwable th) {
            asj.b(th, "ConnectionServiceManager", "ConnectionServiceManager");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x002e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private AMapLocationServer k(Bundle bundle) {
        byte[] bArr;
        if (bundle == null) {
            return null;
        }
        if (bundle.containsKey("key")) {
            try {
                bArr = arn.c(asw.b(bundle.getString("key")), "MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCEYwdO3V2ANrhApjqyk7X8FH5AEaWly58kP9IDAhMqwtIbmcJrUK9oO9Afh3KZnOlDtjiowy733YqpLRO7WBvdbW/c4Dz/d3dy/m+6HMqxaak+GQQRHw/VPdKciaZ3eIZp4MWOyIQwiFSQvPTAo/Na8hV4SgBZHB3lGFw0yu+BmG+h32eIE6p4Y8EDCn+G+yzekX+taMrWTQIysledrygZSGPv1ukbdFDnH/xZEI0dCr9pZT+AZQl3o9a2aMyuRrHM0oupXKKiYl69Y8fKh1Tyd752rF6LrR5uOb9aOfXt18hb+3YL5P9rQ+ZRYbyHYFaxzBPA2jLq0KUQ+Dmg7YhAgMBAAECggEAL9pj0lF3BUHwtssNKdf42QZJMD0BKuDcdZrLV9ifs0f54EJY5enzKw8j76MpdV8N5QVkNX4/BZR0bs9uJogh31oHFs5EXeWbb7V8P7bRrxpNnSAijGBWwscQsyqymf48YlcL28949ujnjoEz3jQjgWOyYnrCgpVhphrQbCGmB5TcZnTFvHfozt/0tzuMj5na5lRnkD0kYXgr0x/SRZcPoCybSpc3t/B/9MAAboGaV/QQkTotr7VOuJfaPRjvg8rzyPzavo3evxsjXj7vDXbN4w0cbk/Uqn2JtvPQ8HoysmF2HdYvILZibvJmWH1hA58b4sn5s6AqFRjMOL7rHdD+gQKBgQD+IzoofmZK5tTxgO9sWsG71IUeshQP9fe159jKCehk1RfuIqqbRP0UcxJiw4eNjHs4zU0HeRL3iF5XfUs0FQanO/pp6YL1xgVdfQlDdTdk6KFHJ0sUJapnJn1S2k7IKfRKE1+rkofSXMYUTsgHF1fDp+gxy4yUMY+h9O+JlKVKOwKBgQDDfaDIblaSm+B0lyG//wFPynAeGd0Q8wcMZbQQ/LWMJZhMZ7fyUZ+A6eL/jB53a2tgnaw2rXBpMe1qu8uSpym2plU0fkgLAnVugS5+KRhOkUHyorcbpVZbs5azf7GlTydR5dI1PHF3Bncemoa6IsEvumHWgQbVyTTz/O9mlFafUwKBgQCvDebms8KUf5JY1F6XfaCLWGVl8nZdVCmQFKbA7Lg2lI5KS3jHQWsupeEZRORffU/3nXsc1apZ9YY+r6CYvI77rRXd1KqPzxos/o7d96TzjkZhc9CEjTlmmh2jb5rqx/Ns/xFcZq/GGH+cx3ODZvHeZQ9NFY+9GLJ+dfB2DX0ZtwKBgQC+9/lZ8telbpqMqpqwqRaJ8LMn5JIdHZu0E6IcuhFLr+ogMW3zTKMpVtGGXEXi2M/TWRPDchiO2tQX4Q5T2/KW19QCbJ5KCwPWiGF3owN4tNOciDGh0xkSidRc0xAh8bnyejSoBry8zlcNUVztdkgMLOGonvCjZWPSOTNQnPYluwKBgCV+WVftpTk3l+OfAJTaXEPNYdh7+WQjzxZKjUaDzx80Ts7hRo2U+EQT7FBjQQNqmmDnWtujo5p1YmJC0FT3n1CVa7g901pb3b0RcOziYWAoJi0/+kLyeo6XBhuLeZ7h90S70GGh1o0V/j/9N1jb5DCL4xKkvdYePPTSTku0BM+n");
            } catch (Throwable th) {
                asj.b(th, "ConnectionServiceManager", "parseData part");
            }
            if (bundle.containsKey("result")) {
                try {
                    JSONObject jSONObject = new JSONObject(new String(arn.a(bArr, asw.b(bundle.getString("result"))), "utf-8"));
                    if (jSONObject.has("error")) {
                        String string = jSONObject.getString("error");
                        if (this.p.equals(string)) {
                            this.c = false;
                        }
                        if (this.q.equals(string)) {
                            this.c = false;
                        }
                        if (this.r.equals(string)) {
                            this.c = false;
                        }
                        this.s.equals(string);
                        return null;
                    }
                    AMapLocationServer aMapLocationServer = new AMapLocationServer("");
                    aMapLocationServer.b(jSONObject);
                    aMapLocationServer.setProvider("lbs");
                    aMapLocationServer.F(7);
                    if ("WGS84".equals(aMapLocationServer.d()) && asj.i(aMapLocationServer.getLatitude(), aMapLocationServer.getLongitude())) {
                        DPoint a2 = com.amap.api.location.e.a(this.b, aMapLocationServer.getLongitude(), aMapLocationServer.getLatitude());
                        aMapLocationServer.setLatitude(a2.getLatitude());
                        aMapLocationServer.setLongitude(a2.getLongitude());
                    }
                    return aMapLocationServer;
                } catch (Throwable th2) {
                    asj.b(th2, ard.class.getName(), "parseData");
                }
            }
            return null;
        }
        bArr = null;
        if (bundle.containsKey("result")) {
        }
        return null;
    }

    final AMapLocationServer Wf() {
        try {
        } catch (Throwable th) {
            asj.b(th, "ConnectionServiceManager", "sendCommand");
        }
        if (this.c && this.l) {
            Bundle bundle = new Bundle();
            bundle.putString("type", "corse");
            bundle.putString("appkey", this.a);
            if (this.bEr != null) {
                this.bEr.l(bundle);
                if (bundle.size() > 0) {
                    return k(bundle);
                }
            }
            return null;
        }
        return null;
    }

    public final void a() {
        try {
            if (this.l) {
                this.b.unbindService(this.bEs);
            }
            if (this.m) {
                this.b.unbindService(this.bEt);
            }
            if (this.n) {
                this.b.unbindService(this.bEu);
            }
        } catch (Throwable th) {
            asj.b(th, "ConnectionServiceManager", "unbindService");
        }
        this.bEr = null;
        this.b = null;
        this.bEr = null;
        this.bEs = null;
        this.bEt = null;
        this.bEu = null;
        if (this.bEw != null) {
            this.bEw.a(-1);
        }
        this.c = true;
        this.l = false;
        this.m = false;
        this.n = false;
    }

    public final void a(final a aVar) {
        try {
            this.bEw = aVar;
            if (this.bEs == null) {
                this.bEs = new ServiceConnection() { // from class: def.ard.1
                    @Override // android.content.ServiceConnection
                    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                        ard.this.bEr = asp.a.e(iBinder);
                        aVar.a(0);
                    }

                    @Override // android.content.ServiceConnection
                    public final void onServiceDisconnected(ComponentName componentName) {
                        ard.this.bEr = null;
                    }
                };
            }
            if (this.bEt == null) {
                this.bEt = new ServiceConnection(this) { // from class: def.ard.2
                    @Override // android.content.ServiceConnection
                    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                    }

                    @Override // android.content.ServiceConnection
                    public final void onServiceDisconnected(ComponentName componentName) {
                    }
                };
            }
            if (this.bEu == null) {
                this.bEu = new ServiceConnection(this) { // from class: def.ard.3
                    @Override // android.content.ServiceConnection
                    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                    }

                    @Override // android.content.ServiceConnection
                    public final void onServiceDisconnected(ComponentName componentName) {
                    }
                };
            }
        } catch (Throwable th) {
            asj.b(th, "ConnectionServiceManager", "init");
        }
    }

    final boolean b() {
        ArrayList<String> Ww;
        ArrayList<String> Wq;
        try {
            if (arz.b(this.b)) {
                this.bEv.putExtra("appkey", this.a);
                this.bEv.setComponent(new ComponentName(this.i, this.j));
                try {
                    this.l = this.b.bindService(this.bEv, this.bEs, 1);
                } catch (Throwable unused) {
                }
                if (!this.l && (Wq = arz.Wq()) != null) {
                    Iterator<String> it = Wq.iterator();
                    while (it.hasNext()) {
                        String next = it.next();
                        if (!next.equals(this.j)) {
                            this.bEv.setComponent(new ComponentName(this.i, next));
                            try {
                                this.l = this.b.bindService(this.bEv, this.bEs, 1);
                            } catch (Throwable unused2) {
                            }
                            if (this.l) {
                                break;
                            }
                        }
                    }
                }
            }
            if (arz.c(this.b)) {
                Intent intent = new Intent();
                intent.putExtra("appkey", this.a);
                intent.setComponent(new ComponentName(this.i, this.k));
                try {
                    this.m = this.b.bindService(intent, this.bEt, 1);
                } catch (Throwable unused3) {
                }
                if (!this.m && (Ww = arz.Ww()) != null) {
                    Iterator<String> it2 = Ww.iterator();
                    while (it2.hasNext()) {
                        String next2 = it2.next();
                        if (!next2.equals(this.k)) {
                            intent.setComponent(new ComponentName(this.i, next2));
                            try {
                                this.m = this.b.bindService(intent, this.bEt, 1);
                            } catch (Throwable unused4) {
                            }
                            if (this.l) {
                                break;
                            }
                        }
                    }
                }
            }
            c();
            if (this.l) {
                if (this.m) {
                    return true;
                }
            }
        } catch (Throwable unused5) {
        }
        return false;
    }

    public final void c() {
        List<asa> WA;
        try {
            if (arz.bW(this.b) && (WA = arz.WA()) != null && WA.size() > 0) {
                for (asa asaVar : WA) {
                    if (asaVar != null) {
                        try {
                            if (asaVar.a()) {
                                Intent intent = new Intent();
                                intent.setComponent(new ComponentName(asaVar.b(), asaVar.c()));
                                if (!TextUtils.isEmpty(asaVar.e())) {
                                    intent.setAction(asaVar.e());
                                }
                                List<Map<String, String>> WF = asaVar.WF();
                                if (WF != null && WF.size() > 0) {
                                    for (int i = 0; i < WF.size(); i++) {
                                        Iterator<Map.Entry<String, String>> it = WF.get(i).entrySet().iterator();
                                        if (it.hasNext()) {
                                            Map.Entry<String, String> next = it.next();
                                            intent.putExtra(next.getKey().toString(), next.getValue().toString());
                                        }
                                    }
                                }
                                if (asaVar.f()) {
                                    this.b.startService(intent);
                                }
                                intent.putExtra("c", asj.c(this.b));
                                boolean bindService = this.b.bindService(intent, this.bEu, 1);
                                if (bindService) {
                                    this.n = bindService;
                                }
                            }
                        } catch (Throwable th) {
                            asj.b(th, "ConnectionServiceManager", "bindOtherService 1");
                        }
                    }
                }
            }
        } catch (Throwable th2) {
            asj.b(th2, "ConnectionServiceManager", "bindOtherService");
        }
    }
}
