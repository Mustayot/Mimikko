/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccz
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Streams.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccz.smali
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.List;
import java.util.Spliterator;
import java.util.Spliterators;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.DoubleStream;
import java.util.stream.IntStream;
import java.util.stream.LongStream;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;

/* compiled from: Streams.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\u001a\u0012\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u0007\u001a\u0012\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00040\u0001*\u00020\u0005H\u0007\u001a\u0012\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00060\u0001*\u00020\u0007H\u0007\u001a\u001e\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\b0\u0001\"\u0004\b\u0000\u0010\b*\b\u0012\u0004\u0012\u0002H\b0\tH\u0007\u001a\u001e\u0010\n\u001a\b\u0012\u0004\u0012\u0002H\b0\t\"\u0004\b\u0000\u0010\b*\b\u0012\u0004\u0012\u0002H\b0\u0001H\u0007\u001a\u0012\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00020\f*\u00020\u0003H\u0007\u001a\u0012\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00040\f*\u00020\u0005H\u0007\u001a\u0012\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00060\f*\u00020\u0007H\u0007\u001a\u001e\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\b0\f\"\u0004\b\u0000\u0010\b*\b\u0012\u0004\u0012\u0002H\b0\tH\u0007¨\u0006\r"}, aMD = {"asSequence", "Lkotlin/sequences/Sequence;", "", "Ljava/util/stream/DoubleStream;", "", "Ljava/util/stream/IntStream;", "", "Ljava/util/stream/LongStream;", "T", "Ljava/util/stream/Stream;", "asStream", "toList", "", "kotlin-stdlib-jdk8"}, aMF = "kotlin.streams", k = 2)
@bwz(name = "StreamsKt")
/* loaded from: classes3.dex */
public final class ccz {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class a<T> implements ccq<T> {
        final /* synthetic */ Stream dRk;

        public a(Stream stream) {
            this.dRk = stream;
        }

        @Override // def.ccq
        @cka
        public Iterator<T> iterator() {
            return this.dRk.iterator();
        }
    }

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class b implements ccq<Integer> {
        final /* synthetic */ IntStream dRl;

        public b(IntStream intStream) {
            this.dRl = intStream;
        }

        @Override // def.ccq
        @cka
        public Iterator<Integer> iterator() {
            return this.dRl.iterator();
        }
    }

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class c implements ccq<Long> {
        final /* synthetic */ LongStream dRm;

        public c(LongStream longStream) {
            this.dRm = longStream;
        }

        @Override // def.ccq
        @cka
        public Iterator<Long> iterator() {
            return this.dRm.iterator();
        }
    }

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class d implements ccq<Double> {
        final /* synthetic */ DoubleStream dRn;

        public d(DoubleStream doubleStream) {
            this.dRn = doubleStream;
        }

        @Override // def.ccq
        @cka
        public Iterator<Double> iterator() {
            return this.dRn.iterator();
        }
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <T> ccq<T> a(@cka Stream<T> stream) {
        bzs.j(stream, "$receiver");
        return new a(stream);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final ccq<Integer> a(@cka IntStream intStream) {
        bzs.j(intStream, "$receiver");
        return new b(intStream);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final ccq<Long> a(@cka LongStream longStream) {
        bzs.j(longStream, "$receiver");
        return new c(longStream);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final ccq<Double> a(@cka DoubleStream doubleStream) {
        bzs.j(doubleStream, "$receiver");
        return new d(doubleStream);
    }

    /* compiled from: Streams.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0010\u0000\u001a&\u0012\f\u0012\n \u0003*\u0004\u0018\u0001H\u0002H\u0002 \u0003*\u0012\u0012\f\u0012\n \u0003*\u0004\u0018\u0001H\u0002H\u0002\u0018\u00010\u00010\u0001\"\u0004\b\u0000\u0010\u0002H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "Ljava/util/Spliterator;", "T", "kotlin.jvm.PlatformType", "get"}, k = 3)
    static final class e<T> implements Supplier<Spliterator<T>> {
        final /* synthetic */ ccq receiver$0;

        e(ccq ccqVar) {
            this.receiver$0 = ccqVar;
        }

        @Override // java.util.function.Supplier
        /* renamed from: aQA, reason: merged with bridge method [inline-methods] */
        public final Spliterator<T> get() {
            return Spliterators.spliteratorUnknownSize(this.receiver$0.iterator(), 16);
        }
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <T> Stream<T> W(@cka ccq<? extends T> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        Stream<T> stream = StreamSupport.stream(new e(ccqVar), 16, false);
        bzs.f(stream, "StreamSupport.stream({ S…literator.ORDERED, false)");
        return stream;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <T> List<T> b(@cka Stream<T> stream) {
        bzs.j(stream, "$receiver");
        Object collect = stream.collect(Collectors.toList());
        bzs.f(collect, "collect(Collectors.toList<T>())");
        return (List) collect;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<Integer> b(@cka IntStream intStream) {
        bzs.j(intStream, "$receiver");
        int[] array = intStream.toArray();
        bzs.f(array, "toArray()");
        return kotlin.collections.l.O(array);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<Long> b(@cka LongStream longStream) {
        bzs.j(longStream, "$receiver");
        long[] array = longStream.toArray();
        bzs.f(array, "toArray()");
        return kotlin.collections.l.C(array);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<Double> b(@cka DoubleStream doubleStream) {
        bzs.j(doubleStream, "$receiver");
        double[] array = doubleStream.toArray();
        bzs.f(array, "toArray()");
        return kotlin.collections.l.x(array);
    }
}
