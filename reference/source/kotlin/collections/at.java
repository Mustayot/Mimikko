package kotlin.collections;

import def.bwz;
import def.bxo;
import def.bxp;
import def.bzs;
import def.cax;
import def.ccq;
import def.cka;
import def.ckb;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Maps.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000~\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010%\n\u0000\n\u0002\u0010&\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010(\n\u0002\u0010)\n\u0002\u0010'\n\u0002\b\u000b\n\u0002\u0010\u001c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0017\u001a\u001e\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\u001a1\u0010\u0006\u001a\u001e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0007j\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u0005`\b\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005H\u0087\b\u001a_\u0010\u0006\u001a\u001e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0007j\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u0005`\b\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u00052*\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n\"\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b¢\u0006\u0002\u0010\f\u001a1\u0010\r\u001a\u001e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000ej\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u0005`\u000f\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005H\u0087\b\u001a_\u0010\r\u001a\u001e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000ej\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u0005`\u000f\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u00052*\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n\"\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b¢\u0006\u0002\u0010\u0010\u001a\u0010\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u0001H\u0001\u001a!\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005H\u0087\b\u001aO\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u00052*\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n\"\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b¢\u0006\u0002\u0010\u0014\u001a4\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u00052\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000bH\u0007\u001a!\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0017\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005H\u0087\b\u001aO\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0017\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u00052*\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n\"\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b¢\u0006\u0002\u0010\u0014\u001a*\u0010\u0018\u001a\u0002H\u0004\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019H\u0087\n¢\u0006\u0002\u0010\u001a\u001a*\u0010\u001b\u001a\u0002H\u0005\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019H\u0087\n¢\u0006\u0002\u0010\u001a\u001a9\u0010\u001c\u001a\u00020\u001d\"\t\b\u0000\u0010\u0004¢\u0006\u0002\b\u001e\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\n¢\u0006\u0002\u0010 \u001a1\u0010!\u001a\u00020\u001d\"\t\b\u0000\u0010\u0004¢\u0006\u0002\b\u001e*\u000e\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0002\b\u00030\u00032\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\b¢\u0006\u0002\u0010 \u001a7\u0010\"\u001a\u00020\u001d\"\u0004\b\u0000\u0010\u0004\"\t\b\u0001\u0010\u0005¢\u0006\u0002\b\u001e*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010#\u001a\u0002H\u0005H\u0087\b¢\u0006\u0002\u0010 \u001aS\u0010$\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u001e\u0010%\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u00020\u001d0&H\u0086\b\u001aG\u0010'\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0012\u0010%\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u00020\u001d0&H\u0086\b\u001aS\u0010(\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u001e\u0010%\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u00020\u001d0&H\u0086\b\u001an\u0010)\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010+\u001a\u0002H*2\u001e\u0010%\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u00020\u001d0&H\u0086\b¢\u0006\u0002\u0010,\u001an\u0010-\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010+\u001a\u0002H*2\u001e\u0010%\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u00020\u001d0&H\u0086\b¢\u0006\u0002\u0010,\u001aG\u0010.\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0012\u0010%\u001a\u000e\u0012\u0004\u0012\u0002H\u0005\u0012\u0004\u0012\u00020\u001d0&H\u0086\b\u001a;\u0010/\u001a\u0004\u0018\u0001H\u0005\"\t\b\u0000\u0010\u0004¢\u0006\u0002\b\u001e\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\n¢\u0006\u0002\u00100\u001a@\u00101\u001a\u0002H\u0005\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u00042\f\u00102\u001a\b\u0012\u0004\u0012\u0002H\u000503H\u0087\b¢\u0006\u0002\u00104\u001a@\u00105\u001a\u0002H\u0005\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u00042\f\u00102\u001a\b\u0012\u0004\u0012\u0002H\u000503H\u0080\b¢\u0006\u0002\u00104\u001a@\u00106\u001a\u0002H\u0005\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\u0006\u0010\u001f\u001a\u0002H\u00042\f\u00102\u001a\b\u0012\u0004\u0012\u0002H\u000503H\u0086\b¢\u0006\u0002\u00104\u001a1\u00107\u001a\u0002H\u0005\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u0004H\u0007¢\u0006\u0002\u00100\u001a'\u00108\u001a\u00020\u001d\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0087\b\u001a9\u00109\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00190:\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0087\n\u001a<\u00109\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050<0;\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0017H\u0087\n¢\u0006\u0002\b=\u001aY\u0010>\u001a\u000e\u0012\u0004\u0012\u0002H?\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0004\b\u0002\u0010?*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u001e\u0010@\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u0002H?0&H\u0086\b\u001at\u0010A\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0004\b\u0002\u0010?\"\u0018\b\u0003\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H?\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010+\u001a\u0002H*2\u001e\u0010@\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u0002H?0&H\u0086\b¢\u0006\u0002\u0010,\u001aY\u0010B\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H?0\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0004\b\u0002\u0010?*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u001e\u0010@\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u0002H?0&H\u0086\b\u001at\u0010C\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0004\b\u0002\u0010?\"\u0018\b\u0003\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H?0\u0017*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010+\u001a\u0002H*2\u001e\u0010@\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019\u0012\u0004\u0012\u0002H?0&H\u0086\b¢\u0006\u0002\u0010,\u001a@\u0010D\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\u0002¢\u0006\u0002\u0010E\u001aH\u0010D\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u000e\u0010F\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00040\nH\u0087\u0002¢\u0006\u0002\u0010G\u001aA\u0010D\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\f\u0010F\u001a\b\u0012\u0004\u0012\u0002H\u00040HH\u0087\u0002\u001aA\u0010D\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\f\u0010F\u001a\b\u0012\u0004\u0012\u0002H\u00040IH\u0087\u0002\u001a2\u0010J\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\n¢\u0006\u0002\u0010L\u001a:\u0010J\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\u000e\u0010F\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00040\nH\u0087\n¢\u0006\u0002\u0010M\u001a3\u0010J\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\f\u0010F\u001a\b\u0012\u0004\u0012\u0002H\u00040HH\u0087\n\u001a3\u0010J\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\f\u0010F\u001a\b\u0012\u0004\u0012\u0002H\u00040IH\u0087\n\u001a0\u0010N\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0000\u001a3\u0010O\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u0005\u0018\u00010\u0003H\u0087\b\u001aT\u0010P\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u001a\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\nH\u0086\u0002¢\u0006\u0002\u0010Q\u001aG\u0010P\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000bH\u0086\u0002\u001aM\u0010P\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0HH\u0086\u0002\u001aI\u0010P\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0014\u0010R\u001a\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0086\u0002\u001aM\u0010P\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0IH\u0086\u0002\u001aJ\u0010S\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u001a\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\nH\u0087\n¢\u0006\u0002\u0010T\u001a=\u0010S\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000bH\u0087\n\u001aC\u0010S\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0HH\u0087\n\u001a=\u0010S\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0012\u0010R\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0087\n\u001aC\u0010S\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0IH\u0087\n\u001aG\u0010U\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u001a\u0010\t\u001a\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n¢\u0006\u0002\u0010T\u001a@\u0010U\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0H\u001a@\u0010U\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u00172\u0018\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0I\u001a;\u0010V\u001a\u0004\u0018\u0001H\u0005\"\t\b\u0000\u0010\u0004¢\u0006\u0002\b\u001e\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\u0006\u0010\u001f\u001a\u0002H\u0004H\u0087\b¢\u0006\u0002\u00100\u001a:\u0010W\u001a\u00020K\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00172\u0006\u0010\u001f\u001a\u0002H\u00042\u0006\u0010#\u001a\u0002H\u0005H\u0087\n¢\u0006\u0002\u0010X\u001a;\u0010Y\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n¢\u0006\u0002\u0010\u0014\u001aQ\u0010Y\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0\n2\u0006\u0010+\u001a\u0002H*¢\u0006\u0002\u0010Z\u001a4\u0010Y\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0H\u001aO\u0010Y\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0H2\u0006\u0010+\u001a\u0002H*¢\u0006\u0002\u0010[\u001a2\u0010Y\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0007\u001aM\u0010Y\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u00032\u0006\u0010+\u001a\u0002H*H\u0007¢\u0006\u0002\u0010\\\u001a4\u0010Y\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0I\u001aO\u0010Y\u001a\u0002H*\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005\"\u0018\b\u0002\u0010**\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00050\u0017*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b0I2\u0006\u0010+\u001a\u0002H*¢\u0006\u0002\u0010]\u001a2\u0010^\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0017\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0007\u001a1\u0010_\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u000b\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0019H\u0087\b\u001a2\u0010`\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0001\u001a1\u0010a\u001a\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0005*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00050\u0003H\u0081\b\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006b"}, aMD = {"INT_MAX_POWER_OF_TWO", "", "emptyMap", "", "K", "V", "hashMapOf", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "pairs", "", "Lkotlin/Pair;", "([Lkotlin/Pair;)Ljava/util/HashMap;", "linkedMapOf", "Ljava/util/LinkedHashMap;", "Lkotlin/collections/LinkedHashMap;", "([Lkotlin/Pair;)Ljava/util/LinkedHashMap;", "mapCapacity", "expectedSize", "mapOf", "([Lkotlin/Pair;)Ljava/util/Map;", "pair", "mutableMapOf", "", "component1", "", "(Ljava/util/Map$Entry;)Ljava/lang/Object;", "component2", "contains", "", "Lkotlin/internal/OnlyInputTypes;", "key", "(Ljava/util/Map;Ljava/lang/Object;)Z", "containsKey", "containsValue", "value", "filter", "predicate", "Lkotlin/Function1;", "filterKeys", "filterNot", "filterNotTo", "M", "destination", "(Ljava/util/Map;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Ljava/util/Map;", "filterTo", "filterValues", "get", "(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;", "getOrElse", "defaultValue", "Lkotlin/Function0;", "(Ljava/util/Map;Ljava/lang/Object;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;", "getOrElseNullable", "getOrPut", "getValue", "isNotEmpty", "iterator", "", "", "", "mutableIterator", "mapKeys", "R", "transform", "mapKeysTo", "mapValues", "mapValuesTo", "minus", "(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Map;", "keys", "(Ljava/util/Map;[Ljava/lang/Object;)Ljava/util/Map;", "", "Lkotlin/sequences/Sequence;", "minusAssign", "", "(Ljava/util/Map;Ljava/lang/Object;)V", "(Ljava/util/Map;[Ljava/lang/Object;)V", "optimizeReadOnlyMap", "orEmpty", "plus", "(Ljava/util/Map;[Lkotlin/Pair;)Ljava/util/Map;", "map", "plusAssign", "(Ljava/util/Map;[Lkotlin/Pair;)V", "putAll", "remove", "set", "(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)V", "toMap", "([Lkotlin/Pair;Ljava/util/Map;)Ljava/util/Map;", "(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/Map;", "(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;", "(Lkotlin/sequences/Sequence;Ljava/util/Map;)Ljava/util/Map;", "toMutableMap", "toPair", "toSingletonMap", "toSingletonMapOrSelf", "kotlin-stdlib"}, aME = "kotlin/collections/MapsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
public class at extends as {
    private static final int dNO = 1073741824;

    @cka
    public static final <K, V> Map<K, V> emptyMap() {
        ad adVar = ad.INSTANCE;
        if (adVar != null) {
            return adVar;
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.Map<K, V>");
    }

    @cka
    public static final <K, V> Map<K, V> c(@cka kotlin.v<? extends K, ? extends V>... vVarArr) {
        bzs.j(vVarArr, "pairs");
        return vVarArr.length > 0 ? aq.a(vVarArr, new LinkedHashMap(aq.rw(vVarArr.length))) : aq.emptyMap();
    }

    @kotlin.internal.f
    private static final <K, V> Map<K, V> aNu() {
        return aq.emptyMap();
    }

    @cka
    public static final <K, V> Map<K, V> b(@cka kotlin.v<? extends K, ? extends V> vVar) {
        bzs.j(vVar, "pair");
        Map<K, V> singletonMap = Collections.singletonMap(vVar.getFirst(), vVar.getSecond());
        bzs.f(singletonMap, "java.util.Collections.si…(pair.first, pair.second)");
        return singletonMap;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> Map<K, V> aNv() {
        return new LinkedHashMap();
    }

    @cka
    public static final <K, V> Map<K, V> d(@cka kotlin.v<? extends K, ? extends V>... vVarArr) {
        bzs.j(vVarArr, "pairs");
        LinkedHashMap linkedHashMap = new LinkedHashMap(aq.rw(vVarArr.length));
        aq.a((Map) linkedHashMap, (kotlin.v[]) vVarArr);
        return linkedHashMap;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> HashMap<K, V> aNw() {
        return new HashMap<>();
    }

    @cka
    public static final <K, V> HashMap<K, V> e(@cka kotlin.v<? extends K, ? extends V>... vVarArr) {
        bzs.j(vVarArr, "pairs");
        HashMap<K, V> hashMap = new HashMap<>(aq.rw(vVarArr.length));
        aq.a((Map) hashMap, (kotlin.v[]) vVarArr);
        return hashMap;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> LinkedHashMap<K, V> aNx() {
        return new LinkedHashMap<>();
    }

    @cka
    public static final <K, V> LinkedHashMap<K, V> f(@cka kotlin.v<? extends K, ? extends V>... vVarArr) {
        bzs.j(vVarArr, "pairs");
        return (LinkedHashMap) aq.a(vVarArr, new LinkedHashMap(aq.rw(vVarArr.length)));
    }

    @kotlin.aa
    public static final int rw(int i) {
        if (i < 3) {
            return i + 1;
        }
        if (i < 1073741824) {
            return i + (i / 3);
        }
        return Integer.MAX_VALUE;
    }

    @kotlin.internal.f
    private static final <K, V> boolean d(@cka Map<? extends K, ? extends V> map) {
        return !map.isEmpty();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.internal.f
    private static final <K, V> Map<K, V> z(@ckb Map<K, ? extends V> map) {
        return map != 0 ? map : aq.emptyMap();
    }

    @kotlin.internal.f
    private static final <K, V> boolean b(@cka Map<? extends K, ? extends V> map, K k) {
        bzs.j(map, "$receiver");
        return map.containsKey(k);
    }

    @kotlin.internal.f
    private static final <K, V> V c(@cka Map<? extends K, ? extends V> map, K k) {
        bzs.j(map, "$receiver");
        return map.get(k);
    }

    @kotlin.internal.f
    private static final <K, V> void a(@cka Map<K, V> map, K k, V v) {
        bzs.j(map, "$receiver");
        map.put(k, v);
    }

    @kotlin.internal.f
    private static final <K> boolean d(@cka Map<? extends K, ?> map, K k) {
        if (map != null) {
            return map.containsKey(k);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.Map<K, *>");
    }

    @kotlin.internal.f
    private static final <K, V> boolean e(@cka Map<K, ? extends V> map, V v) {
        return map.containsValue(v);
    }

    @kotlin.internal.f
    private static final <K, V> V f(@cka Map<? extends K, V> map, K k) {
        if (map != null) {
            return (V) cax.dy(map).remove(k);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableMap<K, V>");
    }

    @kotlin.internal.f
    private static final <K, V> K m(@cka Map.Entry<? extends K, ? extends V> entry) {
        bzs.j(entry, "$receiver");
        return entry.getKey();
    }

    @kotlin.internal.f
    private static final <K, V> V n(@cka Map.Entry<? extends K, ? extends V> entry) {
        bzs.j(entry, "$receiver");
        return entry.getValue();
    }

    @kotlin.internal.f
    private static final <K, V> kotlin.v<K, V> o(@cka Map.Entry<? extends K, ? extends V> entry) {
        return new kotlin.v<>(entry.getKey(), entry.getValue());
    }

    @kotlin.internal.f
    private static final <K, V> V a(@cka Map<K, ? extends V> map, K k, bxo<? extends V> bxoVar) {
        V v = map.get(k);
        return v != null ? v : bxoVar.invoke();
    }

    public static final <K, V> V b(@cka Map<K, ? extends V> map, K k, @cka bxo<? extends V> bxoVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxoVar, "defaultValue");
        V v = map.get(k);
        return (v != null || map.containsKey(k)) ? v : bxoVar.invoke();
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final <K, V> V g(@cka Map<K, ? extends V> map, K k) {
        bzs.j(map, "$receiver");
        return (V) aq.a(map, k);
    }

    public static final <K, V> V c(@cka Map<K, V> map, K k, @cka bxo<? extends V> bxoVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxoVar, "defaultValue");
        V v = map.get(k);
        if (v != null) {
            return v;
        }
        V invoke = bxoVar.invoke();
        map.put(k, invoke);
        return invoke;
    }

    @kotlin.internal.f
    private static final <K, V> Iterator<Map.Entry<K, V>> A(@cka Map<? extends K, ? extends V> map) {
        bzs.j(map, "$receiver");
        return map.entrySet().iterator();
    }

    @bwz(name = "mutableIterator")
    @kotlin.internal.f
    private static final <K, V> Iterator<Map.Entry<K, V>> B(@cka Map<K, V> map) {
        bzs.j(map, "$receiver");
        return map.entrySet().iterator();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V, R, M extends Map<? super K, ? super R>> M a(@cka Map<? extends K, ? extends V> map, @cka M m, @cka bxp<? super Map.Entry<? extends K, ? extends V>, ? extends R> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "transform");
        Iterator<T> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Object) it.next();
            m.put(entry.getKey(), bxpVar.invoke(entry));
        }
        return m;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V, R, M extends Map<? super R, ? super V>> M b(@cka Map<? extends K, ? extends V> map, @cka M m, @cka bxp<? super Map.Entry<? extends K, ? extends V>, ? extends R> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "transform");
        Iterator<T> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Object) it.next();
            m.put(bxpVar.invoke(entry), entry.getValue());
        }
        return m;
    }

    public static final <K, V> void a(@cka Map<? super K, ? super V> map, @cka kotlin.v<? extends K, ? extends V>[] vVarArr) {
        bzs.j(map, "$receiver");
        bzs.j(vVarArr, "pairs");
        for (kotlin.v<? extends K, ? extends V> vVar : vVarArr) {
            map.put(vVar.component1(), vVar.component2());
        }
    }

    public static final <K, V> void a(@cka Map<? super K, ? super V> map, @cka Iterable<? extends kotlin.v<? extends K, ? extends V>> iterable) {
        bzs.j(map, "$receiver");
        bzs.j(iterable, "pairs");
        for (kotlin.v<? extends K, ? extends V> vVar : iterable) {
            map.put(vVar.component1(), vVar.component2());
        }
    }

    public static final <K, V> void a(@cka Map<? super K, ? super V> map, @cka ccq<? extends kotlin.v<? extends K, ? extends V>> ccqVar) {
        bzs.j(map, "$receiver");
        bzs.j(ccqVar, "pairs");
        for (kotlin.v<? extends K, ? extends V> vVar : ccqVar) {
            map.put(vVar.component1(), vVar.component2());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V, R> Map<K, R> d(@cka Map<? extends K, ? extends V> map, @cka bxp<? super Map.Entry<? extends K, ? extends V>, ? extends R> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "transform");
        LinkedHashMap linkedHashMap = new LinkedHashMap(aq.rw(map.size()));
        Iterator<T> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Object) it.next();
            linkedHashMap.put(entry.getKey(), bxpVar.invoke(entry));
        }
        return linkedHashMap;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V, R> Map<R, V> e(@cka Map<? extends K, ? extends V> map, @cka bxp<? super Map.Entry<? extends K, ? extends V>, ? extends R> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "transform");
        LinkedHashMap linkedHashMap = new LinkedHashMap(aq.rw(map.size()));
        Iterator<T> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Object) it.next();
            linkedHashMap.put(bxpVar.invoke(entry), entry.getValue());
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> f(@cka Map<? extends K, ? extends V> map, @cka bxp<? super K, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "predicate");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (bxpVar.invoke(entry.getKey()).booleanValue()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> g(@cka Map<? extends K, ? extends V> map, @cka bxp<? super V, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "predicate");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (bxpVar.invoke(entry.getValue()).booleanValue()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M c(@cka Map<? extends K, ? extends V> map, @cka M m, @cka bxp<? super Map.Entry<? extends K, ? extends V>, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "predicate");
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (bxpVar.invoke(entry).booleanValue()) {
                m.put(entry.getKey(), entry.getValue());
            }
        }
        return m;
    }

    @cka
    public static final <K, V> Map<K, V> h(@cka Map<? extends K, ? extends V> map, @cka bxp<? super Map.Entry<? extends K, ? extends V>, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "predicate");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (bxpVar.invoke(entry).booleanValue()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M d(@cka Map<? extends K, ? extends V> map, @cka M m, @cka bxp<? super Map.Entry<? extends K, ? extends V>, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "predicate");
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (!bxpVar.invoke(entry).booleanValue()) {
                m.put(entry.getKey(), entry.getValue());
            }
        }
        return m;
    }

    @cka
    public static final <K, V> Map<K, V> i(@cka Map<? extends K, ? extends V> map, @cka bxp<? super Map.Entry<? extends K, ? extends V>, Boolean> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "predicate");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            if (!bxpVar.invoke(entry).booleanValue()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> aJ(@cka Iterable<? extends kotlin.v<? extends K, ? extends V>> iterable) {
        bzs.j(iterable, "$receiver");
        if (iterable instanceof Collection) {
            Collection collection = (Collection) iterable;
            switch (collection.size()) {
                case 0:
                    return aq.emptyMap();
                case 1:
                    return aq.b(iterable instanceof List ? (kotlin.v<? extends K, ? extends V>) ((List) iterable).get(0) : iterable.iterator().next());
                default:
                    return aq.a(iterable, new LinkedHashMap(aq.rw(collection.size())));
            }
        }
        return aq.E(aq.a(iterable, new LinkedHashMap()));
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M a(@cka Iterable<? extends kotlin.v<? extends K, ? extends V>> iterable, @cka M m) {
        bzs.j(iterable, "$receiver");
        bzs.j(m, "destination");
        aq.a((Map) m, (Iterable) iterable);
        return m;
    }

    @cka
    public static final <K, V> Map<K, V> g(@cka kotlin.v<? extends K, ? extends V>[] vVarArr) {
        bzs.j(vVarArr, "$receiver");
        switch (vVarArr.length) {
            case 0:
                return aq.emptyMap();
            case 1:
                return aq.b(vVarArr[0]);
            default:
                return aq.a(vVarArr, new LinkedHashMap(aq.rw(vVarArr.length)));
        }
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M a(@cka kotlin.v<? extends K, ? extends V>[] vVarArr, @cka M m) {
        bzs.j(vVarArr, "$receiver");
        bzs.j(m, "destination");
        aq.a((Map) m, (kotlin.v[]) vVarArr);
        return m;
    }

    @cka
    public static final <K, V> Map<K, V> a(@cka ccq<? extends kotlin.v<? extends K, ? extends V>> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        return aq.E(aq.a(ccqVar, new LinkedHashMap()));
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M a(@cka ccq<? extends kotlin.v<? extends K, ? extends V>> ccqVar, @cka M m) {
        bzs.j(ccqVar, "$receiver");
        bzs.j(m, "destination");
        aq.a((Map) m, (ccq) ccqVar);
        return m;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> C(@cka Map<? extends K, ? extends V> map) {
        bzs.j(map, "$receiver");
        switch (map.size()) {
            case 0:
                return aq.emptyMap();
            case 1:
                return aq.G(map);
            default:
                return aq.D(map);
        }
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> D(@cka Map<? extends K, ? extends V> map) {
        bzs.j(map, "$receiver");
        return new LinkedHashMap(map);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M c(@cka Map<? extends K, ? extends V> map, @cka M m) {
        bzs.j(map, "$receiver");
        bzs.j(m, "destination");
        m.putAll(map);
        return m;
    }

    @cka
    public static final <K, V> Map<K, V> a(@cka Map<? extends K, ? extends V> map, @cka kotlin.v<? extends K, ? extends V> vVar) {
        bzs.j(map, "$receiver");
        bzs.j(vVar, "pair");
        if (map.isEmpty()) {
            return aq.b(vVar);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        linkedHashMap.put(vVar.getFirst(), vVar.getSecond());
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> b(@cka Map<? extends K, ? extends V> map, @cka Iterable<? extends kotlin.v<? extends K, ? extends V>> iterable) {
        bzs.j(map, "$receiver");
        bzs.j(iterable, "pairs");
        if (map.isEmpty()) {
            return aq.aJ(iterable);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        aq.a((Map) linkedHashMap, (Iterable) iterable);
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> b(@cka Map<? extends K, ? extends V> map, @cka kotlin.v<? extends K, ? extends V>[] vVarArr) {
        bzs.j(map, "$receiver");
        bzs.j(vVarArr, "pairs");
        if (map.isEmpty()) {
            return aq.g(vVarArr);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        aq.a((Map) linkedHashMap, (kotlin.v[]) vVarArr);
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> b(@cka Map<? extends K, ? extends V> map, @cka ccq<? extends kotlin.v<? extends K, ? extends V>> ccqVar) {
        bzs.j(map, "$receiver");
        bzs.j(ccqVar, "pairs");
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        aq.a((Map) linkedHashMap, (ccq) ccqVar);
        return aq.E(linkedHashMap);
    }

    @cka
    public static final <K, V> Map<K, V> d(@cka Map<? extends K, ? extends V> map, @cka Map<? extends K, ? extends V> map2) {
        bzs.j(map, "$receiver");
        bzs.j(map2, "map");
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        linkedHashMap.putAll(map2);
        return linkedHashMap;
    }

    @kotlin.internal.f
    private static final <K, V> void b(@cka Map<? super K, ? super V> map, kotlin.v<? extends K, ? extends V> vVar) {
        bzs.j(map, "$receiver");
        map.put(vVar.getFirst(), vVar.getSecond());
    }

    @kotlin.internal.f
    private static final <K, V> void c(@cka Map<? super K, ? super V> map, Iterable<? extends kotlin.v<? extends K, ? extends V>> iterable) {
        bzs.j(map, "$receiver");
        aq.a((Map) map, (Iterable) iterable);
    }

    @kotlin.internal.f
    private static final <K, V> void c(@cka Map<? super K, ? super V> map, kotlin.v<? extends K, ? extends V>[] vVarArr) {
        bzs.j(map, "$receiver");
        aq.a((Map) map, (kotlin.v[]) vVarArr);
    }

    @kotlin.internal.f
    private static final <K, V> void c(@cka Map<? super K, ? super V> map, ccq<? extends kotlin.v<? extends K, ? extends V>> ccqVar) {
        bzs.j(map, "$receiver");
        aq.a((Map) map, (ccq) ccqVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.internal.f
    private static final <K, V> void e(@cka Map<? super K, ? super V> map, Map<K, ? extends V> map2) {
        bzs.j(map, "$receiver");
        map.putAll(map2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> h(@cka Map<? extends K, ? extends V> map, K k) {
        bzs.j(map, "$receiver");
        Map D = aq.D(map);
        D.remove(k);
        return aq.E(D);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> d(@cka Map<? extends K, ? extends V> map, @cka Iterable<? extends K> iterable) {
        bzs.j(map, "$receiver");
        bzs.j(iterable, "keys");
        Map D = aq.D(map);
        t.d((Collection) D.keySet(), (Iterable) iterable);
        return aq.E(D);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> a(@cka Map<? extends K, ? extends V> map, @cka K[] kArr) {
        bzs.j(map, "$receiver");
        bzs.j(kArr, "keys");
        Map D = aq.D(map);
        t.d((Collection) D.keySet(), (Object[]) kArr);
        return aq.E(D);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K, V> Map<K, V> d(@cka Map<? extends K, ? extends V> map, @cka ccq<? extends K> ccqVar) {
        bzs.j(map, "$receiver");
        bzs.j(ccqVar, "keys");
        Map D = aq.D(map);
        t.d((Collection) D.keySet(), (ccq) ccqVar);
        return aq.E(D);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> void i(@cka Map<K, V> map, K k) {
        bzs.j(map, "$receiver");
        map.remove(k);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> void e(@cka Map<K, V> map, Iterable<? extends K> iterable) {
        bzs.j(map, "$receiver");
        t.d((Collection) map.keySet(), (Iterable) iterable);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> void b(@cka Map<K, V> map, K[] kArr) {
        bzs.j(map, "$receiver");
        t.d((Collection) map.keySet(), (Object[]) kArr);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> void e(@cka Map<K, V> map, ccq<? extends K> ccqVar) {
        bzs.j(map, "$receiver");
        t.d((Collection) map.keySet(), (ccq) ccqVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V> Map<K, V> E(@cka Map<K, ? extends V> map) {
        bzs.j(map, "$receiver");
        switch (map.size()) {
            case 0:
                return aq.emptyMap();
            case 1:
                return aq.G(map);
            default:
                return map;
        }
    }

    @kotlin.internal.f
    private static final <K, V> Map<K, V> F(@cka Map<K, ? extends V> map) {
        return aq.G(map);
    }

    @cka
    public static final <K, V> Map<K, V> G(@cka Map<? extends K, ? extends V> map) {
        bzs.j(map, "$receiver");
        Map.Entry<? extends K, ? extends V> next = map.entrySet().iterator().next();
        Map<K, V> singletonMap = Collections.singletonMap(next.getKey(), next.getValue());
        bzs.f(singletonMap, "java.util.Collections.singletonMap(key, value)");
        bzs.f(singletonMap, "with (entries.iterator()…ingletonMap(key, value) }");
        return singletonMap;
    }
}
