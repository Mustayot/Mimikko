package kotlin.collections;

import android.R;
import def.atc;
import def.bxp;
import def.bya;
import def.bye;
import def.byf;
import def.bzs;
import def.caq;
import def.cax;
import def.cka;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* compiled from: Grouping.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000L\n\u0000\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010%\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0010&\n\u0002\b\u0005\u001a\u009b\u0001\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0001\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052b\u0010\u0006\u001a^\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0015\u0012\u0013\u0018\u0001H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0013\u0012\u00110\r¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000e\u0012\u0004\u0012\u0002H\u00030\u0007H\u0087\b\u001a´\u0001\u0010\u000f\u001a\u0002H\u0010\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003\"\u0016\b\u0003\u0010\u0010*\u0010\u0012\u0006\b\u0000\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0011*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0012\u001a\u0002H\u00102b\u0010\u0006\u001a^\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0015\u0012\u0013\u0018\u0001H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0013\u0012\u00110\r¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000e\u0012\u0004\u0012\u0002H\u00030\u0007H\u0087\b¢\u0006\u0002\u0010\u0013\u001a0\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00150\u0001\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u0005H\u0007\u001aI\u0010\u0016\u001a\u0002H\u0010\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0016\b\u0002\u0010\u0010*\u0010\u0012\u0006\b\u0000\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00150\u0011*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0012\u001a\u0002H\u0010H\u0007¢\u0006\u0002\u0010\u0017\u001a¼\u0001\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0001\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u000526\u0010\u0019\u001a2\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001a2K\u0010\u0006\u001aG\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001bH\u0087\b\u001a|\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0001\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u001c\u001a\u0002H\u000326\u0010\u0006\u001a2\u0012\u0013\u0012\u0011H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001aH\u0087\b¢\u0006\u0002\u0010\u001d\u001aÕ\u0001\u0010\u001e\u001a\u0002H\u0010\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003\"\u0016\b\u0003\u0010\u0010*\u0010\u0012\u0006\b\u0000\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0011*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0012\u001a\u0002H\u001026\u0010\u0019\u001a2\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001a2K\u0010\u0006\u001aG\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001bH\u0087\b¢\u0006\u0002\u0010\u001f\u001a\u0090\u0001\u0010\u001e\u001a\u0002H\u0010\"\u0004\b\u0000\u0010\u0004\"\u0004\b\u0001\u0010\u0002\"\u0004\b\u0002\u0010\u0003\"\u0016\b\u0003\u0010\u0010*\u0010\u0012\u0006\b\u0000\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0011*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0012\u001a\u0002H\u00102\u0006\u0010\u001c\u001a\u0002H\u000326\u0010\u0006\u001a2\u0012\u0013\u0012\u0011H\u0003¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H\u00030\u001aH\u0087\b¢\u0006\u0002\u0010 \u001aW\u0010!\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0011\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\"\"\u0004\b\u0002\u0010\u0003*\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\"0\u00112\u001e\u0010#\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\"0%\u0012\u0004\u0012\u0002H\u00030$H\u0081\b\u001a\u0088\u0001\u0010&\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H'0\u0001\"\u0004\b\u0000\u0010'\"\b\b\u0001\u0010\u0004*\u0002H'\"\u0004\b\u0002\u0010\u0002*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052K\u0010\u0006\u001aG\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H'¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H'0\u001bH\u0087\b\u001a¡\u0001\u0010(\u001a\u0002H\u0010\"\u0004\b\u0000\u0010'\"\b\b\u0001\u0010\u0004*\u0002H'\"\u0004\b\u0002\u0010\u0002\"\u0016\b\u0003\u0010\u0010*\u0010\u0012\u0006\b\u0000\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H'0\u0011*\u000e\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0012\u001a\u0002H\u00102K\u0010\u0006\u001aG\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0013\u0012\u0011H'¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\u000b\u0012\u0013\u0012\u0011H\u0004¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\f\u0012\u0004\u0012\u0002H'0\u001bH\u0087\b¢\u0006\u0002\u0010)¨\u0006*"}, aMD = {"aggregate", "", "K", "R", "T", "Lkotlin/collections/Grouping;", "operation", "Lkotlin/Function4;", "Lkotlin/ParameterName;", "name", "key", "accumulator", "element", "", "first", "aggregateTo", "M", "", "destination", "(Lkotlin/collections/Grouping;Ljava/util/Map;Lkotlin/jvm/functions/Function4;)Ljava/util/Map;", "eachCount", "", "eachCountTo", "(Lkotlin/collections/Grouping;Ljava/util/Map;)Ljava/util/Map;", "fold", "initialValueSelector", "Lkotlin/Function2;", "Lkotlin/Function3;", "initialValue", "(Lkotlin/collections/Grouping;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/Map;", "foldTo", "(Lkotlin/collections/Grouping;Ljava/util/Map;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;)Ljava/util/Map;", "(Lkotlin/collections/Grouping;Ljava/util/Map;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/Map;", "mapValuesInPlace", "V", atc.b, "Lkotlin/Function1;", "", "reduce", "S", "reduceTo", "(Lkotlin/collections/Grouping;Ljava/util/Map;Lkotlin/jvm/functions/Function3;)Ljava/util/Map;", "kotlin-stdlib"}, k = 2)
/* loaded from: classes2.dex */
public final class ah {
    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R> Map<K, R> a(@cka ag<T, ? extends K> agVar, @cka byf<? super K, ? super R, ? super T, ? super Boolean, ? extends R> byfVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(byfVar, "operation");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            Object cT = agVar.cT(next);
            R.bool boolVar = (Object) linkedHashMap.get(cT);
            linkedHashMap.put(cT, byfVar.invoke(cT, boolVar, next, Boolean.valueOf(boolVar == null && !linkedHashMap.containsKey(cT))));
        }
        return linkedHashMap;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R, M extends Map<? super K, R>> M a(@cka ag<T, ? extends K> agVar, @cka M m, @cka byf<? super K, ? super R, ? super T, ? super Boolean, ? extends R> byfVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(m, "destination");
        bzs.j(byfVar, "operation");
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            Object cT = agVar.cT(next);
            R.bool boolVar = (Object) m.get(cT);
            m.put(cT, byfVar.invoke(cT, boolVar, next, Boolean.valueOf(boolVar == null && !m.containsKey(cT))));
        }
        return m;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K> Map<K, Integer> a(@cka ag<T, ? extends K> agVar) {
        bzs.j(agVar, "$receiver");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            K cT = agVar.cT(aNg.next());
            Object obj = linkedHashMap.get(cT);
            if (obj == null && !linkedHashMap.containsKey(cT)) {
                obj = new caq.f();
            }
            caq.f fVar = (caq.f) obj;
            fVar.element++;
            linkedHashMap.put(cT, fVar);
        }
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            if (entry == null) {
                throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableMap.MutableEntry<K, R>");
            }
            cax.dB(entry).setValue(Integer.valueOf(((caq.f) entry.getValue()).element));
        }
        return cax.dy(linkedHashMap);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, M extends Map<? super K, Integer>> M a(@cka ag<T, ? extends K> agVar, @cka M m) {
        bzs.j(agVar, "$receiver");
        bzs.j(m, "destination");
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            K cT = agVar.cT(aNg.next());
            Object obj = m.get(cT);
            if (obj == null && !m.containsKey(cT)) {
                obj = 0;
            }
            m.put(cT, Integer.valueOf(((Number) obj).intValue() + 1));
        }
        return m;
    }

    @kotlin.aa
    @kotlin.internal.f
    private static final <K, V, R> Map<K, R> a(@cka Map<K, V> map, bxp<? super Map.Entry<? extends K, ? extends V>, ? extends R> bxpVar) {
        Iterator<T> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            if (entry == null) {
                throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableMap.MutableEntry<K, R>");
            }
            cax.dB(entry).setValue(bxpVar.invoke(entry));
        }
        if (map != null) {
            return cax.dy(map);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableMap<K, R>");
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R> Map<K, R> a(@cka ag<T, ? extends K> agVar, @cka bya<? super K, ? super T, ? extends R> byaVar, @cka bye<? super K, ? super R, ? super T, ? extends R> byeVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(byaVar, "initialValueSelector");
        bzs.j(byeVar, "operation");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            Object cT = agVar.cT(next);
            R r = (Object) linkedHashMap.get(cT);
            if (r == null && !linkedHashMap.containsKey(cT)) {
                r = byaVar.invoke(cT, next);
            }
            linkedHashMap.put(cT, byeVar.invoke(cT, r, next));
        }
        return linkedHashMap;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R, M extends Map<? super K, R>> M a(@cka ag<T, ? extends K> agVar, @cka M m, @cka bya<? super K, ? super T, ? extends R> byaVar, @cka bye<? super K, ? super R, ? super T, ? extends R> byeVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(m, "destination");
        bzs.j(byaVar, "initialValueSelector");
        bzs.j(byeVar, "operation");
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            Object cT = agVar.cT(next);
            R r = (Object) m.get(cT);
            if (r == null && !m.containsKey(cT)) {
                r = byaVar.invoke(cT, next);
            }
            m.put(cT, byeVar.invoke(cT, r, next));
        }
        return m;
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R> Map<K, R> a(@cka ag<T, ? extends K> agVar, R r, @cka bya<? super R, ? super T, ? extends R> byaVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(byaVar, "operation");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            K cT = agVar.cT(next);
            R.color colorVar = (Object) linkedHashMap.get(cT);
            if (colorVar == null && !linkedHashMap.containsKey(cT)) {
                colorVar = (Object) r;
            }
            linkedHashMap.put(cT, byaVar.invoke(colorVar, next));
        }
        return linkedHashMap;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object] */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T, K, R, M extends Map<? super K, R>> M a(@cka ag<T, ? extends K> agVar, @cka M m, R r, @cka bya<? super R, ? super T, ? extends R> byaVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(m, "destination");
        bzs.j(byaVar, "operation");
        Iterator<T> aNg = agVar.aNg();
        while (aNg.hasNext()) {
            ?? next = aNg.next();
            K cT = agVar.cT(next);
            R.color colorVar = (Object) m.get(cT);
            if (colorVar == null && !m.containsKey(cT)) {
                colorVar = (Object) r;
            }
            m.put(cT, byaVar.invoke(colorVar, next));
        }
        return m;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <S, T extends S, K> Map<K, S> a(@cka ag<T, ? extends K> agVar, @cka bye<? super K, ? super S, ? super T, ? extends S> byeVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(byeVar, "operation");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator aNg = agVar.aNg();
        while (aNg.hasNext()) {
            S s = (Object) aNg.next();
            Object cT = agVar.cT(s);
            R.bool boolVar = (Object) linkedHashMap.get(cT);
            if (!(boolVar == null && !linkedHashMap.containsKey(cT))) {
                s = byeVar.invoke(cT, boolVar, s);
            }
            linkedHashMap.put(cT, s);
        }
        return linkedHashMap;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <S, T extends S, K, M extends Map<? super K, S>> M a(@cka ag<T, ? extends K> agVar, @cka M m, @cka bye<? super K, ? super S, ? super T, ? extends S> byeVar) {
        bzs.j(agVar, "$receiver");
        bzs.j(m, "destination");
        bzs.j(byeVar, "operation");
        Iterator aNg = agVar.aNg();
        while (aNg.hasNext()) {
            S s = (Object) aNg.next();
            Object cT = agVar.cT(s);
            R.bool boolVar = (Object) m.get(cT);
            if (!(boolVar == null && !m.containsKey(cT))) {
                s = byeVar.invoke(cT, boolVar, s);
            }
            m.put(cT, s);
        }
        return m;
    }
}
