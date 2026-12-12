package kotlin.text;

import def.ber;
import def.bxo;
import def.bxp;
import def.bya;
import def.bye;
import def.bzs;
import def.bzt;
import def.cay;
import def.cbv;
import def.cbx;
import def.ccb;
import def.ccq;
import def.ccr;
import def.cka;
import def.ckb;
import io.reactivex.annotations.SchedulerSupport;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeSet;
import kotlin.ad;
import kotlin.al;
import kotlin.an;
import kotlin.collections.ag;
import kotlin.collections.ai;
import kotlin.collections.aj;
import kotlin.collections.aq;
import kotlin.collections.bb;
import kotlin.collections.bf;

/* compiled from: _Strings.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000Ú\u0001\n\u0000\n\u0002\u0010\u000b\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\f\n\u0002\b\u0002\n\u0002\u0010\u001c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010%\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u001f\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0000\n\u0002\b\b\n\u0002\u0010\u000f\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a!\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\n\u0010\u0006\u001a\u00020\u0001*\u00020\u0002\u001a!\u0010\u0006\u001a\u00020\u0001*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0010\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00050\b*\u00020\u0002\u001a\u0010\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00050\n*\u00020\u0002\u001aE\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u0002H\r\u0012\u0004\u0012\u0002H\u000e0\f\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e*\u00020\u00022\u001e\u0010\u000f\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\r\u0012\u0004\u0012\u0002H\u000e0\u00100\u0004H\u0086\b\u001a3\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u0002H\r\u0012\u0004\u0012\u00020\u00050\f\"\u0004\b\u0000\u0010\r*\u00020\u00022\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u0004H\u0086\b\u001aM\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u0002H\r\u0012\u0004\u0012\u0002H\u000e0\f\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e*\u00020\u00022\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u00042\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\u000e0\u0004H\u0086\b\u001aN\u0010\u0014\u001a\u0002H\u0015\"\u0004\b\u0000\u0010\r\"\u0018\b\u0001\u0010\u0015*\u0012\u0012\u0006\b\u0000\u0012\u0002H\r\u0012\u0006\b\u0000\u0012\u00020\u00050\u0016*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H\u00152\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u0004H\u0086\b¢\u0006\u0002\u0010\u0018\u001ah\u0010\u0014\u001a\u0002H\u0015\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e\"\u0018\b\u0002\u0010\u0015*\u0012\u0012\u0006\b\u0000\u0012\u0002H\r\u0012\u0006\b\u0000\u0012\u0002H\u000e0\u0016*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H\u00152\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u00042\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\u000e0\u0004H\u0086\b¢\u0006\u0002\u0010\u0019\u001a`\u0010\u001a\u001a\u0002H\u0015\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e\"\u0018\b\u0002\u0010\u0015*\u0012\u0012\u0006\b\u0000\u0012\u0002H\r\u0012\u0006\b\u0000\u0012\u0002H\u000e0\u0016*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H\u00152\u001e\u0010\u000f\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\r\u0012\u0004\u0012\u0002H\u000e0\u00100\u0004H\u0086\b¢\u0006\u0002\u0010\u0018\u001a\u001a\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001c*\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001fH\u0007\u001a4\u0010\u001b\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u0002H 0\u0004H\u0007\u001a\u001a\u0010!\u001a\b\u0012\u0004\u0012\u00020\u001d0\n*\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001fH\u0007\u001a4\u0010!\u001a\b\u0012\u0004\u0012\u0002H 0\n\"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u0002H 0\u0004H\u0007\u001a\r\u0010\"\u001a\u00020\u001f*\u00020\u0002H\u0087\b\u001a!\u0010\"\u001a\u00020\u001f*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0012\u0010#\u001a\u00020\u0002*\u00020\u00022\u0006\u0010$\u001a\u00020\u001f\u001a\u0012\u0010#\u001a\u00020\u001d*\u00020\u001d2\u0006\u0010$\u001a\u00020\u001f\u001a\u0012\u0010%\u001a\u00020\u0002*\u00020\u00022\u0006\u0010$\u001a\u00020\u001f\u001a\u0012\u0010%\u001a\u00020\u001d*\u00020\u001d2\u0006\u0010$\u001a\u00020\u001f\u001a!\u0010&\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u0010&\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u0010'\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u0010'\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0015\u0010(\u001a\u00020\u0005*\u00020\u00022\u0006\u0010)\u001a\u00020\u001fH\u0087\b\u001a)\u0010*\u001a\u00020\u0005*\u00020\u00022\u0006\u0010)\u001a\u00020\u001f2\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\u00050\u0004H\u0087\b\u001a\u001c\u0010,\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0006\u0010)\u001a\u00020\u001fH\u0087\b¢\u0006\u0002\u0010-\u001a!\u0010.\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u0010.\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a6\u0010/\u001a\u00020\u0002*\u00020\u00022'\u0010\u0003\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000100H\u0086\b\u001a6\u0010/\u001a\u00020\u001d*\u00020\u001d2'\u0010\u0003\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000100H\u0086\b\u001aQ\u00103\u001a\u0002H4\"\f\b\u0000\u00104*\u000605j\u0002`6*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42'\u0010\u0003\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000100H\u0086\b¢\u0006\u0002\u00107\u001a!\u00108\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u00108\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a<\u00109\u001a\u0002H4\"\f\b\u0000\u00104*\u000605j\u0002`6*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b¢\u0006\u0002\u0010:\u001a<\u0010;\u001a\u0002H4\"\f\b\u0000\u00104*\u000605j\u0002`6*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b¢\u0006\u0002\u0010:\u001a(\u0010<\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0087\b¢\u0006\u0002\u0010=\u001a(\u0010>\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0087\b¢\u0006\u0002\u0010=\u001a\n\u0010?\u001a\u00020\u0005*\u00020\u0002\u001a!\u0010?\u001a\u00020\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0011\u0010@\u001a\u0004\u0018\u00010\u0005*\u00020\u0002¢\u0006\u0002\u0010A\u001a(\u0010@\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b¢\u0006\u0002\u0010=\u001a3\u0010B\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u00022\u0018\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u0002H 0\b0\u0004H\u0086\b\u001aL\u0010C\u001a\u0002H4\"\u0004\b\u0000\u0010 \"\u0010\b\u0001\u00104*\n\u0012\u0006\b\u0000\u0012\u0002H 0D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42\u0018\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u0002H 0\b0\u0004H\u0086\b¢\u0006\u0002\u0010E\u001aI\u0010F\u001a\u0002H \"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010G\u001a\u0002H 2'\u0010H\u001a#\u0012\u0013\u0012\u0011H ¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 00H\u0086\b¢\u0006\u0002\u0010J\u001a^\u0010K\u001a\u0002H \"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010G\u001a\u0002H 2<\u0010H\u001a8\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0013\u0012\u0011H ¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 0LH\u0086\b¢\u0006\u0002\u0010M\u001aI\u0010N\u001a\u0002H \"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010G\u001a\u0002H 2'\u0010H\u001a#\u0012\u0004\u0012\u00020\u0005\u0012\u0013\u0012\u0011H ¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u0002H 00H\u0086\b¢\u0006\u0002\u0010J\u001a^\u0010O\u001a\u0002H \"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010G\u001a\u0002H 2<\u0010H\u001a8\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0013\u0012\u0011H ¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u0002H 0LH\u0086\b¢\u0006\u0002\u0010M\u001a!\u0010P\u001a\u00020Q*\u00020\u00022\u0012\u0010R\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020Q0\u0004H\u0086\b\u001a6\u0010S\u001a\u00020Q*\u00020\u00022'\u0010R\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020Q00H\u0086\b\u001a)\u0010T\u001a\u00020\u0005*\u00020\u00022\u0006\u0010)\u001a\u00020\u001f2\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\u00050\u0004H\u0087\b\u001a\u0019\u0010U\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0006\u0010)\u001a\u00020\u001f¢\u0006\u0002\u0010-\u001a9\u0010V\u001a\u0014\u0012\u0004\u0012\u0002H\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u001c0\f\"\u0004\b\u0000\u0010\r*\u00020\u00022\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u0004H\u0086\b\u001aS\u0010V\u001a\u0014\u0012\u0004\u0012\u0002H\r\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u000e0\u001c0\f\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e*\u00020\u00022\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u00042\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\u000e0\u0004H\u0086\b\u001aR\u0010W\u001a\u0002H\u0015\"\u0004\b\u0000\u0010\r\"\u001c\b\u0001\u0010\u0015*\u0016\u0012\u0006\b\u0000\u0012\u0002H\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050X0\u0016*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H\u00152\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u0004H\u0086\b¢\u0006\u0002\u0010\u0018\u001al\u0010W\u001a\u0002H\u0015\"\u0004\b\u0000\u0010\r\"\u0004\b\u0001\u0010\u000e\"\u001c\b\u0002\u0010\u0015*\u0016\u0012\u0006\b\u0000\u0012\u0002H\r\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u000e0X0\u0016*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H\u00152\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u00042\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\u000e0\u0004H\u0086\b¢\u0006\u0002\u0010\u0019\u001a5\u0010Y\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0Z\"\u0004\b\u0000\u0010\r*\u00020\u00022\u0014\b\u0004\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H\r0\u0004H\u0087\b\u001a!\u0010[\u001a\u00020\u001f*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a!\u0010\\\u001a\u00020\u001f*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\n\u0010]\u001a\u00020\u0005*\u00020\u0002\u001a!\u0010]\u001a\u00020\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0011\u0010^\u001a\u0004\u0018\u00010\u0005*\u00020\u0002¢\u0006\u0002\u0010A\u001a(\u0010^\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b¢\u0006\u0002\u0010=\u001a-\u0010_\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u00022\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 0\u0004H\u0086\b\u001aB\u0010`\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u00022'\u0010\u000f\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 00H\u0086\b\u001aH\u0010a\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\b\b\u0000\u0010 *\u00020b*\u00020\u00022)\u0010\u000f\u001a%\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u0001H 00H\u0086\b\u001aa\u0010c\u001a\u0002H4\"\b\b\u0000\u0010 *\u00020b\"\u0010\b\u0001\u00104*\n\u0012\u0006\b\u0000\u0012\u0002H 0D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42)\u0010\u000f\u001a%\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u0001H 00H\u0086\b¢\u0006\u0002\u0010d\u001a[\u0010e\u001a\u0002H4\"\u0004\b\u0000\u0010 \"\u0010\b\u0001\u00104*\n\u0012\u0006\b\u0000\u0012\u0002H 0D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42'\u0010\u000f\u001a#\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 00H\u0086\b¢\u0006\u0002\u0010d\u001a3\u0010f\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\b\b\u0000\u0010 *\u00020b*\u00020\u00022\u0014\u0010\u000f\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u0001H 0\u0004H\u0086\b\u001aL\u0010g\u001a\u0002H4\"\b\b\u0000\u0010 *\u00020b\"\u0010\b\u0001\u00104*\n\u0012\u0006\b\u0000\u0012\u0002H 0D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42\u0014\u0010\u000f\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u0001H 0\u0004H\u0086\b¢\u0006\u0002\u0010E\u001aF\u0010h\u001a\u0002H4\"\u0004\b\u0000\u0010 \"\u0010\b\u0001\u00104*\n\u0012\u0006\b\u0000\u0012\u0002H 0D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H42\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 0\u0004H\u0086\b¢\u0006\u0002\u0010E\u001a\u0011\u0010i\u001a\u0004\u0018\u00010\u0005*\u00020\u0002¢\u0006\u0002\u0010A\u001a8\u0010j\u001a\u0004\u0018\u00010\u0005\"\u000e\b\u0000\u0010 *\b\u0012\u0004\u0012\u0002H 0k*\u00020\u00022\u0012\u0010l\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 0\u0004H\u0086\b¢\u0006\u0002\u0010=\u001a-\u0010m\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u001a\u0010n\u001a\u0016\u0012\u0006\b\u0000\u0012\u00020\u00050oj\n\u0012\u0006\b\u0000\u0012\u00020\u0005`p¢\u0006\u0002\u0010q\u001a\u0011\u0010r\u001a\u0004\u0018\u00010\u0005*\u00020\u0002¢\u0006\u0002\u0010A\u001a8\u0010s\u001a\u0004\u0018\u00010\u0005\"\u000e\b\u0000\u0010 *\b\u0012\u0004\u0012\u0002H 0k*\u00020\u00022\u0012\u0010l\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u0002H 0\u0004H\u0086\b¢\u0006\u0002\u0010=\u001a-\u0010t\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u001a\u0010n\u001a\u0016\u0012\u0006\b\u0000\u0012\u00020\u00050oj\n\u0012\u0006\b\u0000\u0012\u00020\u0005`p¢\u0006\u0002\u0010q\u001a\n\u0010u\u001a\u00020\u0001*\u00020\u0002\u001a!\u0010u\u001a\u00020\u0001*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a0\u0010v\u001a\u0002Hw\"\b\b\u0000\u0010w*\u00020\u0002*\u0002Hw2\u0012\u0010R\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020Q0\u0004H\u0087\b¢\u0006\u0002\u0010x\u001a-\u0010y\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u0010*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a-\u0010y\u001a\u000e\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u001d0\u0010*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a6\u0010z\u001a\u00020\u0005*\u00020\u00022'\u0010H\u001a#\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000500H\u0086\b\u001aK\u0010{\u001a\u00020\u0005*\u00020\u00022<\u0010H\u001a8\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050LH\u0086\b\u001a6\u0010|\u001a\u00020\u0005*\u00020\u00022'\u0010H\u001a#\u0012\u0004\u0012\u00020\u0005\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u000500H\u0086\b\u001aK\u0010}\u001a\u00020\u0005*\u00020\u00022<\u0010H\u001a8\u0012\u0013\u0012\u00110\u001f¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b()\u0012\u0004\u0012\u00020\u0005\u0012\u0013\u0012\u00110\u0005¢\u0006\f\b1\u0012\b\b2\u0012\u0004\b\b(I\u0012\u0004\u0012\u00020\u00050LH\u0086\b\u001a\n\u0010~\u001a\u00020\u0002*\u00020\u0002\u001a\r\u0010~\u001a\u00020\u001d*\u00020\u001dH\u0087\b\u001a\n\u0010\u007f\u001a\u00020\u0005*\u00020\u0002\u001a!\u0010\u007f\u001a\u00020\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\u0012\u0010\u0080\u0001\u001a\u0004\u0018\u00010\u0005*\u00020\u0002¢\u0006\u0002\u0010A\u001a)\u0010\u0080\u0001\u001a\u0004\u0018\u00010\u0005*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b¢\u0006\u0002\u0010=\u001a\u001a\u0010\u0081\u0001\u001a\u00020\u0002*\u00020\u00022\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u001f0\b\u001a\u0015\u0010\u0081\u0001\u001a\u00020\u0002*\u00020\u00022\b\u0010\u0082\u0001\u001a\u00030\u0083\u0001\u001a\u001d\u0010\u0081\u0001\u001a\u00020\u001d*\u00020\u001d2\r\u0010\u0082\u0001\u001a\b\u0012\u0004\u0012\u00020\u001f0\bH\u0087\b\u001a\u0015\u0010\u0081\u0001\u001a\u00020\u001d*\u00020\u001d2\b\u0010\u0082\u0001\u001a\u00030\u0083\u0001\u001a\"\u0010\u0084\u0001\u001a\u00020\u001f*\u00020\u00022\u0012\u0010l\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u001f0\u0004H\u0086\b\u001a$\u0010\u0085\u0001\u001a\u00030\u0086\u0001*\u00020\u00022\u0013\u0010l\u001a\u000f\u0012\u0004\u0012\u00020\u0005\u0012\u0005\u0012\u00030\u0086\u00010\u0004H\u0086\b\u001a\u0013\u0010\u0087\u0001\u001a\u00020\u0002*\u00020\u00022\u0006\u0010$\u001a\u00020\u001f\u001a\u0013\u0010\u0087\u0001\u001a\u00020\u001d*\u00020\u001d2\u0006\u0010$\u001a\u00020\u001f\u001a\u0013\u0010\u0088\u0001\u001a\u00020\u0002*\u00020\u00022\u0006\u0010$\u001a\u00020\u001f\u001a\u0013\u0010\u0088\u0001\u001a\u00020\u001d*\u00020\u001d2\u0006\u0010$\u001a\u00020\u001f\u001a\"\u0010\u0089\u0001\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\"\u0010\u0089\u0001\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\"\u0010\u008a\u0001\u001a\u00020\u0002*\u00020\u00022\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a\"\u0010\u008a\u0001\u001a\u00020\u001d*\u00020\u001d2\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0004H\u0086\b\u001a+\u0010\u008b\u0001\u001a\u0002H4\"\u0010\b\u0000\u00104*\n\u0012\u0006\b\u0000\u0012\u00020\u00050D*\u00020\u00022\u0006\u0010\u0017\u001a\u0002H4¢\u0006\u0003\u0010\u008c\u0001\u001a\u001d\u0010\u008d\u0001\u001a\u0014\u0012\u0004\u0012\u00020\u00050\u008e\u0001j\t\u0012\u0004\u0012\u00020\u0005`\u008f\u0001*\u00020\u0002\u001a\u0011\u0010\u0090\u0001\u001a\b\u0012\u0004\u0012\u00020\u00050\u001c*\u00020\u0002\u001a\u0011\u0010\u0091\u0001\u001a\b\u0012\u0004\u0012\u00020\u00050X*\u00020\u0002\u001a\u0012\u0010\u0092\u0001\u001a\t\u0012\u0004\u0012\u00020\u00050\u0093\u0001*\u00020\u0002\u001a\u0012\u0010\u0094\u0001\u001a\t\u0012\u0004\u0012\u00020\u00050\u0095\u0001*\u00020\u0002\u001a1\u0010\u0096\u0001\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001c*\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\t\b\u0002\u0010\u0097\u0001\u001a\u00020\u001f2\t\b\u0002\u0010\u0098\u0001\u001a\u00020\u0001H\u0007\u001aK\u0010\u0096\u0001\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\t\b\u0002\u0010\u0097\u0001\u001a\u00020\u001f2\t\b\u0002\u0010\u0098\u0001\u001a\u00020\u00012\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u0002H 0\u0004H\u0007\u001a1\u0010\u0099\u0001\u001a\b\u0012\u0004\u0012\u00020\u001d0\n*\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\t\b\u0002\u0010\u0097\u0001\u001a\u00020\u001f2\t\b\u0002\u0010\u0098\u0001\u001a\u00020\u0001H\u0007\u001aK\u0010\u0099\u0001\u001a\b\u0012\u0004\u0012\u0002H 0\n\"\u0004\b\u0000\u0010 *\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u001f2\t\b\u0002\u0010\u0097\u0001\u001a\u00020\u001f2\t\b\u0002\u0010\u0098\u0001\u001a\u00020\u00012\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u0002H 0\u0004H\u0007\u001a\u0018\u0010\u009a\u0001\u001a\u000f\u0012\u000b\u0012\t\u0012\u0004\u0012\u00020\u00050\u009b\u00010\b*\u00020\u0002\u001a)\u0010\u009c\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00100\u001c*\u00020\u00022\u0007\u0010\u009d\u0001\u001a\u00020\u0002H\u0086\u0004\u001a]\u0010\u009c\u0001\u001a\b\u0012\u0004\u0012\u0002H\u000e0\u001c\"\u0004\b\u0000\u0010\u000e*\u00020\u00022\u0007\u0010\u009d\u0001\u001a\u00020\u000228\u0010\u000f\u001a4\u0012\u0014\u0012\u00120\u0005¢\u0006\r\b1\u0012\t\b2\u0012\u0005\b\b(\u009e\u0001\u0012\u0014\u0012\u00120\u0005¢\u0006\r\b1\u0012\t\b2\u0012\u0005\b\b(\u009f\u0001\u0012\u0004\u0012\u0002H\u000e00H\u0086\b\u001a\u001f\u0010 \u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00100\u001c*\u00020\u0002H\u0007\u001aT\u0010 \u0001\u001a\b\u0012\u0004\u0012\u0002H 0\u001c\"\u0004\b\u0000\u0010 *\u00020\u000228\u0010\u000f\u001a4\u0012\u0014\u0012\u00120\u0005¢\u0006\r\b1\u0012\t\b2\u0012\u0005\b\b(\u009e\u0001\u0012\u0014\u0012\u00120\u0005¢\u0006\r\b1\u0012\t\b2\u0012\u0005\b\b(\u009f\u0001\u0012\u0004\u0012\u0002H 00H\u0087\b¨\u0006¡\u0001"}, aMD = {"all", "", "", "predicate", "Lkotlin/Function1;", "", "any", "asIterable", "", "asSequence", "Lkotlin/sequences/Sequence;", "associate", "", "K", "V", "transform", "Lkotlin/Pair;", "associateBy", "keySelector", "valueTransform", "associateByTo", "M", "", "destination", "(Ljava/lang/CharSequence;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Ljava/util/Map;", "(Ljava/lang/CharSequence;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Ljava/util/Map;", "associateTo", "chunked", "", "", "size", "", "R", "chunkedSequence", "count", "drop", "n", "dropLast", "dropLastWhile", "dropWhile", "elementAt", "index", "elementAtOrElse", "defaultValue", "elementAtOrNull", "(Ljava/lang/CharSequence;I)Ljava/lang/Character;", "filter", "filterIndexed", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "filterIndexedTo", "C", "Ljava/lang/Appendable;", "Lkotlin/text/Appendable;", "(Ljava/lang/CharSequence;Ljava/lang/Appendable;Lkotlin/jvm/functions/Function2;)Ljava/lang/Appendable;", "filterNot", "filterNotTo", "(Ljava/lang/CharSequence;Ljava/lang/Appendable;Lkotlin/jvm/functions/Function1;)Ljava/lang/Appendable;", "filterTo", "find", "(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/Character;", "findLast", "first", "firstOrNull", "(Ljava/lang/CharSequence;)Ljava/lang/Character;", "flatMap", "flatMapTo", "", "(Ljava/lang/CharSequence;Ljava/util/Collection;Lkotlin/jvm/functions/Function1;)Ljava/util/Collection;", "fold", "initial", "operation", "acc", "(Ljava/lang/CharSequence;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "foldIndexed", "Lkotlin/Function3;", "(Ljava/lang/CharSequence;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;)Ljava/lang/Object;", "foldRight", "foldRightIndexed", "forEach", "", "action", "forEachIndexed", "getOrElse", "getOrNull", "groupBy", "groupByTo", "", "groupingBy", "Lkotlin/collections/Grouping;", "indexOfFirst", "indexOfLast", "last", "lastOrNull", "map", "mapIndexed", "mapIndexedNotNull", "", "mapIndexedNotNullTo", "(Ljava/lang/CharSequence;Ljava/util/Collection;Lkotlin/jvm/functions/Function2;)Ljava/util/Collection;", "mapIndexedTo", "mapNotNull", "mapNotNullTo", "mapTo", "max", "maxBy", "", "selector", "maxWith", "comparator", "Ljava/util/Comparator;", "Lkotlin/Comparator;", "(Ljava/lang/CharSequence;Ljava/util/Comparator;)Ljava/lang/Character;", "min", "minBy", "minWith", SchedulerSupport.NONE, "onEach", "S", "(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/CharSequence;", "partition", "reduce", "reduceIndexed", "reduceRight", "reduceRightIndexed", "reversed", "single", "singleOrNull", "slice", "indices", "Lkotlin/ranges/IntRange;", "sumBy", "sumByDouble", "", "take", "takeLast", "takeLastWhile", "takeWhile", "toCollection", "(Ljava/lang/CharSequence;Ljava/util/Collection;)Ljava/util/Collection;", "toHashSet", "Ljava/util/HashSet;", "Lkotlin/collections/HashSet;", "toList", "toMutableList", "toSet", "", "toSortedSet", "Ljava/util/SortedSet;", "windowed", "step", "partialWindows", "windowedSequence", "withIndex", "Lkotlin/collections/IndexedValue;", "zip", "other", com.umeng.commonsdk.proguard.g.al, "b", "zipWithNext", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class x extends w {

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class b implements ccq<Character> {
        final /* synthetic */ CharSequence dRN;

        public b(CharSequence charSequence) {
            this.dRN = charSequence;
        }

        @Override // def.ccq
        @cka
        public Iterator<Character> iterator() {
            return p.C(this.dRN);
        }
    }

    @kotlin.internal.f
    private static final char d(@cka CharSequence charSequence, int i) {
        return charSequence.charAt(i);
    }

    /* compiled from: Iterables.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0010\u001c\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/collections/CollectionsKt__IterablesKt$Iterable$1", "", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterable<Character> {
        final /* synthetic */ CharSequence dRN;

        public a(CharSequence charSequence) {
            this.dRN = charSequence;
        }

        @Override // java.lang.Iterable
        @cka
        public Iterator<Character> iterator() {
            return p.C(this.dRN);
        }
    }

    @kotlin.internal.f
    private static final char a(@cka CharSequence charSequence, int i, bxp<? super Integer, Character> bxpVar) {
        return (i < 0 || i > p.E(charSequence)) ? bxpVar.invoke(Integer.valueOf(i)).charValue() : charSequence.charAt(i);
    }

    @kotlin.internal.f
    private static final Character e(@cka CharSequence charSequence, int i) {
        return p.f(charSequence, i);
    }

    public static final char H(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() == 0) {
            throw new NoSuchElementException("Char sequence is empty.");
        }
        return charSequence.charAt(0);
    }

    public static final char f(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                return charAt;
            }
        }
        throw new NoSuchElementException("Char sequence contains no character matching the predicate.");
    }

    @ckb
    public static final Character I(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() == 0) {
            return null;
        }
        return Character.valueOf(charSequence.charAt(0));
    }

    @ckb
    public static final Character g(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                return Character.valueOf(charAt);
            }
        }
        return null;
    }

    @kotlin.internal.f
    private static final char b(@cka CharSequence charSequence, int i, bxp<? super Integer, Character> bxpVar) {
        return (i < 0 || i > p.E(charSequence)) ? bxpVar.invoke(Integer.valueOf(i)).charValue() : charSequence.charAt(i);
    }

    @ckb
    public static final Character f(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        if (i < 0 || i > p.E(charSequence)) {
            return null;
        }
        return Character.valueOf(charSequence.charAt(i));
    }

    public static final int h(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            if (bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return i;
            }
        }
        return -1;
    }

    public static final int i(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int length = charSequence.length() - 1; length >= 0; length--) {
            if (bxpVar.invoke(Character.valueOf(charSequence.charAt(length))).booleanValue()) {
                return length;
            }
        }
        return -1;
    }

    public static final char J(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() == 0) {
            throw new NoSuchElementException("Char sequence is empty.");
        }
        return charSequence.charAt(p.E(charSequence));
    }

    public static final char j(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        char charAt;
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        do {
            length--;
            if (length >= 0) {
                charAt = charSequence.charAt(length);
            } else {
                throw new NoSuchElementException("Char sequence contains no character matching the predicate.");
            }
        } while (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue());
        return charAt;
    }

    @ckb
    public static final Character K(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() == 0) {
            return null;
        }
        return Character.valueOf(charSequence.charAt(charSequence.length() - 1));
    }

    @ckb
    public static final Character k(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        char charAt;
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                return null;
            }
            charAt = charSequence.charAt(length);
        } while (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue());
        return Character.valueOf(charAt);
    }

    public static final char L(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        switch (charSequence.length()) {
            case 0:
                throw new NoSuchElementException("Char sequence is empty.");
            case 1:
                return charSequence.charAt(0);
            default:
                throw new IllegalArgumentException("Char sequence has more than one element.");
        }
    }

    public static final char l(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        Character ch = (Character) null;
        boolean z = false;
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                if (z) {
                    throw new IllegalArgumentException("Char sequence contains more than one matching element.");
                }
                ch = Character.valueOf(charAt);
                z = true;
            }
        }
        if (!z) {
            throw new NoSuchElementException("Char sequence contains no character matching the predicate.");
        }
        if (ch != null) {
            return ch.charValue();
        }
        throw new an("null cannot be cast to non-null type kotlin.Char");
    }

    @ckb
    public static final Character M(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() == 1) {
            return Character.valueOf(charSequence.charAt(0));
        }
        return null;
    }

    @ckb
    public static final Character m(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        Character ch = (Character) null;
        boolean z = false;
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                if (z) {
                    return null;
                }
                ch = Character.valueOf(charAt);
                z = true;
            }
        }
        if (z) {
            return ch;
        }
        return null;
    }

    @cka
    public static final CharSequence g(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        return charSequence.subSequence(ccb.cC(i, charSequence.length()), charSequence.length());
    }

    @cka
    public static final String Z(@cka String str, int i) {
        bzs.j(str, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        String substring = str.substring(ccb.cC(i, str.length()));
        bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
        return substring;
    }

    @cka
    public static final CharSequence h(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        return p.i(charSequence, ccb.cB(charSequence.length() - i, 0));
    }

    @cka
    public static final String aa(@cka String str, int i) {
        bzs.j(str, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        return p.ab(str, ccb.cB(str.length() - i, 0));
    }

    @cka
    public static final CharSequence n(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int E = p.E(charSequence); E >= 0; E--) {
            if (!bxpVar.invoke(Character.valueOf(charSequence.charAt(E))).booleanValue()) {
                return charSequence.subSequence(0, E + 1);
            }
        }
        return "";
    }

    @cka
    public static final String e(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int E = p.E(str); E >= 0; E--) {
            if (!bxpVar.invoke(Character.valueOf(str.charAt(E))).booleanValue()) {
                String substring = str.substring(0, E + 1);
                bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                return substring;
            }
        }
        return "";
    }

    @cka
    public static final CharSequence o(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            if (!bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return charSequence.subSequence(i, charSequence.length());
            }
        }
        return "";
    }

    @cka
    public static final String f(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = str.length();
        for (int i = 0; i < length; i++) {
            if (!bxpVar.invoke(Character.valueOf(str.charAt(i))).booleanValue()) {
                String substring = str.substring(i);
                bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
                return substring;
            }
        }
        return "";
    }

    @cka
    public static final CharSequence p(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        StringBuilder sb = new StringBuilder();
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
        }
        return sb;
    }

    @cka
    public static final String g(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        String str2 = str;
        StringBuilder sb = new StringBuilder();
        int length = str2.length();
        for (int i = 0; i < length; i++) {
            char charAt = str2.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
        }
        String sb2 = sb.toString();
        bzs.f(sb2, "filterTo(StringBuilder(), predicate).toString()");
        return sb2;
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka bya<? super Integer, ? super Character, Boolean> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "predicate");
        StringBuilder sb = new StringBuilder();
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            char charAt = charSequence.charAt(i);
            int i3 = i2 + 1;
            if (byaVar.invoke(Integer.valueOf(i2), Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
            i++;
            i2 = i3;
        }
        return sb;
    }

    @cka
    public static final String a(@cka String str, @cka bya<? super Integer, ? super Character, Boolean> byaVar) {
        bzs.j(str, "$receiver");
        bzs.j(byaVar, "predicate");
        String str2 = str;
        StringBuilder sb = new StringBuilder();
        int i = 0;
        int i2 = 0;
        while (i < str2.length()) {
            char charAt = str2.charAt(i);
            int i3 = i2 + 1;
            if (byaVar.invoke(Integer.valueOf(i2), Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
            i++;
            i2 = i3;
        }
        String sb2 = sb.toString();
        bzs.f(sb2, "filterIndexedTo(StringBu…(), predicate).toString()");
        return sb2;
    }

    @cka
    public static final CharSequence q(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
        }
        return sb;
    }

    @cka
    public static final String h(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        String str2 = str;
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < str2.length(); i++) {
            char charAt = str2.charAt(i);
            if (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            }
        }
        String sb2 = sb.toString();
        bzs.f(sb2, "filterNotTo(StringBuilder(), predicate).toString()");
        return sb2;
    }

    @cka
    public static final <C extends Appendable> C a(@cka CharSequence charSequence, @cka C c2, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                c2.append(charAt);
            }
        }
        return c2;
    }

    @cka
    public static final <C extends Appendable> C b(@cka CharSequence charSequence, @cka C c2, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                c2.append(charAt);
            }
        }
        return c2;
    }

    @cka
    public static final CharSequence d(@cka CharSequence charSequence, @cka cbx cbxVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cbxVar, "indices");
        return cbxVar.isEmpty() ? "" : p.a(charSequence, cbxVar);
    }

    @cka
    public static final String d(@cka String str, @cka cbx cbxVar) {
        bzs.j(str, "$receiver");
        bzs.j(cbxVar, "indices");
        return cbxVar.isEmpty() ? "" : p.b(str, cbxVar);
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka Iterable<Integer> iterable) {
        bzs.j(charSequence, "$receiver");
        bzs.j(iterable, "indices");
        int a2 = kotlin.collections.t.a(iterable, 10);
        if (a2 == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder(a2);
        Iterator<Integer> it = iterable.iterator();
        while (it.hasNext()) {
            sb.append(charSequence.charAt(it.next().intValue()));
        }
        return sb;
    }

    @kotlin.internal.f
    private static final String b(@cka String str, Iterable<Integer> iterable) {
        if (str != null) {
            return p.a(str, iterable).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final CharSequence i(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        return charSequence.subSequence(0, ccb.cC(i, charSequence.length()));
    }

    @cka
    public static final String ab(@cka String str, int i) {
        bzs.j(str, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        String substring = str.substring(0, ccb.cC(i, str.length()));
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static final CharSequence j(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        int length = charSequence.length();
        return charSequence.subSequence(length - ccb.cC(i, length), length);
    }

    @cka
    public static final String ac(@cka String str, int i) {
        bzs.j(str, "$receiver");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Requested character count " + i + " is less than zero.").toString());
        }
        int length = str.length();
        String substring = str.substring(length - ccb.cC(i, length));
        bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
        return substring;
    }

    @cka
    public static final CharSequence r(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int E = p.E(charSequence); E >= 0; E--) {
            if (!bxpVar.invoke(Character.valueOf(charSequence.charAt(E))).booleanValue()) {
                return charSequence.subSequence(E + 1, charSequence.length());
            }
        }
        return charSequence.subSequence(0, charSequence.length());
    }

    @cka
    public static final String i(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int E = p.E(str); E >= 0; E--) {
            if (!bxpVar.invoke(Character.valueOf(str.charAt(E))).booleanValue()) {
                String substring = str.substring(E + 1);
                bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
                return substring;
            }
        }
        return str;
    }

    @cka
    public static final CharSequence s(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            if (!bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return charSequence.subSequence(0, i);
            }
        }
        return charSequence.subSequence(0, charSequence.length());
    }

    @cka
    public static final String j(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = str.length();
        for (int i = 0; i < length; i++) {
            if (!bxpVar.invoke(Character.valueOf(str.charAt(i))).booleanValue()) {
                String substring = str.substring(0, i);
                bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                return substring;
            }
        }
        return str;
    }

    @cka
    public static final CharSequence N(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        StringBuilder reverse = new StringBuilder(charSequence).reverse();
        bzs.f(reverse, "StringBuilder(this).reverse()");
        return reverse;
    }

    @kotlin.internal.f
    private static final String nU(@cka String str) {
        if (str != null) {
            return p.N(str).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final <K, V> Map<K, V> t(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends kotlin.v<? extends K, ? extends V>> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        LinkedHashMap linkedHashMap = new LinkedHashMap(ccb.cB(aq.rw(charSequence.length()), 16));
        for (int i = 0; i < charSequence.length(); i++) {
            kotlin.v<? extends K, ? extends V> invoke = bxpVar.invoke(Character.valueOf(charSequence.charAt(i)));
            linkedHashMap.put(invoke.getFirst(), invoke.getSecond());
        }
        return linkedHashMap;
    }

    @cka
    public static final <K> Map<K, Character> u(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends K> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "keySelector");
        LinkedHashMap linkedHashMap = new LinkedHashMap(ccb.cB(aq.rw(charSequence.length()), 16));
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            linkedHashMap.put(bxpVar.invoke(Character.valueOf(charAt)), Character.valueOf(charAt));
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, V> a(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends K> bxpVar, @cka bxp<? super Character, ? extends V> bxpVar2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "keySelector");
        bzs.j(bxpVar2, "valueTransform");
        LinkedHashMap linkedHashMap = new LinkedHashMap(ccb.cB(aq.rw(charSequence.length()), 16));
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            linkedHashMap.put(bxpVar.invoke(Character.valueOf(charAt)), bxpVar2.invoke(Character.valueOf(charAt)));
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, M extends Map<? super K, ? super Character>> M a(@cka CharSequence charSequence, @cka M m, @cka bxp<? super Character, ? extends K> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "keySelector");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            m.put(bxpVar.invoke(Character.valueOf(charAt)), Character.valueOf(charAt));
        }
        return m;
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M a(@cka CharSequence charSequence, @cka M m, @cka bxp<? super Character, ? extends K> bxpVar, @cka bxp<? super Character, ? extends V> bxpVar2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "keySelector");
        bzs.j(bxpVar2, "valueTransform");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            m.put(bxpVar.invoke(Character.valueOf(charAt)), bxpVar2.invoke(Character.valueOf(charAt)));
        }
        return m;
    }

    @cka
    public static final <K, V, M extends Map<? super K, ? super V>> M b(@cka CharSequence charSequence, @cka M m, @cka bxp<? super Character, ? extends kotlin.v<? extends K, ? extends V>> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "transform");
        for (int i = 0; i < charSequence.length(); i++) {
            kotlin.v<? extends K, ? extends V> invoke = bxpVar.invoke(Character.valueOf(charSequence.charAt(i)));
            m.put(invoke.getFirst(), invoke.getSecond());
        }
        return m;
    }

    @cka
    public static final <C extends Collection<? super Character>> C a(@cka CharSequence charSequence, @cka C c2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        for (int i = 0; i < charSequence.length(); i++) {
            c2.add(Character.valueOf(charSequence.charAt(i)));
        }
        return c2;
    }

    @cka
    public static final HashSet<Character> O(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return (HashSet) p.a(charSequence, new HashSet(aq.rw(charSequence.length())));
    }

    @cka
    public static final List<Character> P(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        switch (charSequence.length()) {
            case 0:
                return kotlin.collections.t.emptyList();
            case 1:
                return kotlin.collections.t.cU(Character.valueOf(charSequence.charAt(0)));
            default:
                return p.Q(charSequence);
        }
    }

    @cka
    public static final List<Character> Q(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return (List) p.a(charSequence, new ArrayList(charSequence.length()));
    }

    @cka
    public static final Set<Character> R(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        switch (charSequence.length()) {
            case 0:
                return bb.emptySet();
            case 1:
                return bb.cX(Character.valueOf(charSequence.charAt(0)));
            default:
                return (Set) p.a(charSequence, new LinkedHashSet(aq.rw(charSequence.length())));
        }
    }

    @cka
    public static final SortedSet<Character> S(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return (SortedSet) p.a(charSequence, new TreeSet());
    }

    @cka
    public static final <R> List<R> v(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends Iterable<? extends R>> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < charSequence.length(); i++) {
            kotlin.collections.t.c((Collection) arrayList, (Iterable) bxpVar.invoke(Character.valueOf(charSequence.charAt(i))));
        }
        return arrayList;
    }

    @cka
    public static final <R, C extends Collection<? super R>> C a(@cka CharSequence charSequence, @cka C c2, @cka bxp<? super Character, ? extends Iterable<? extends R>> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(bxpVar, "transform");
        for (int i = 0; i < charSequence.length(); i++) {
            kotlin.collections.t.c((Collection) c2, (Iterable) bxpVar.invoke(Character.valueOf(charSequence.charAt(i))));
        }
        return c2;
    }

    @cka
    public static final <K> Map<K, List<Character>> w(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends K> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "keySelector");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            K invoke = bxpVar.invoke(Character.valueOf(charAt));
            Object obj = linkedHashMap.get(invoke);
            if (obj == null) {
                obj = new ArrayList();
                linkedHashMap.put(invoke, obj);
            }
            ((List) obj).add(Character.valueOf(charAt));
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, V> Map<K, List<V>> b(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends K> bxpVar, @cka bxp<? super Character, ? extends V> bxpVar2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "keySelector");
        bzs.j(bxpVar2, "valueTransform");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            K invoke = bxpVar.invoke(Character.valueOf(charAt));
            List<V> list = linkedHashMap.get(invoke);
            if (list == null) {
                list = new ArrayList<>();
                linkedHashMap.put(invoke, list);
            }
            list.add(bxpVar2.invoke(Character.valueOf(charAt)));
        }
        return linkedHashMap;
    }

    @cka
    public static final <K, M extends Map<? super K, List<Character>>> M c(@cka CharSequence charSequence, @cka M m, @cka bxp<? super Character, ? extends K> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "keySelector");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            K invoke = bxpVar.invoke(Character.valueOf(charAt));
            Object obj = m.get(invoke);
            if (obj == null) {
                obj = new ArrayList();
                m.put(invoke, obj);
            }
            ((List) obj).add(Character.valueOf(charAt));
        }
        return m;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <K, V, M extends Map<? super K, List<V>>> M b(@cka CharSequence charSequence, @cka M m, @cka bxp<? super Character, ? extends K> bxpVar, @cka bxp<? super Character, ? extends V> bxpVar2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(m, "destination");
        bzs.j(bxpVar, "keySelector");
        bzs.j(bxpVar2, "valueTransform");
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            K invoke = bxpVar.invoke(Character.valueOf(charAt));
            Object obj = m.get(invoke);
            if (obj == null) {
                obj = new ArrayList();
                m.put(invoke, obj);
            }
            ((List) obj).add(bxpVar2.invoke(Character.valueOf(charAt)));
        }
        return m;
    }

    /* JADX INFO: Add missing generic type declarations: [K] */
    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\f\n\u0002\b\u0005\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0003J\u0015\u0010\u0004\u001a\u00028\u00002\u0006\u0010\u0005\u001a\u00020\u0002H\u0016¢\u0006\u0002\u0010\u0006J\u000e\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00020\bH\u0016¨\u0006\t"}, aMD = {"kotlin/text/StringsKt___StringsKt$groupingBy$1", "Lkotlin/collections/Grouping;", "", "(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)V", "keyOf", "element", "(C)Ljava/lang/Object;", "sourceIterator", "", "kotlin-stdlib"}, k = 1)
    public static final class d<K> implements ag<Character, K> {
        final /* synthetic */ bxp dNH;
        final /* synthetic */ CharSequence receiver$0;

        public d(CharSequence charSequence, bxp bxpVar) {
            this.receiver$0 = charSequence;
            this.dNH = bxpVar;
        }

        @Override // kotlin.collections.ag
        public /* synthetic */ Object cT(Character ch) {
            return o(ch.charValue());
        }

        @Override // kotlin.collections.ag
        @cka
        public Iterator<Character> aNg() {
            return p.C(this.receiver$0);
        }

        public K o(char c) {
            return (K) this.dNH.invoke(Character.valueOf(c));
        }
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <K> ag<Character, K> x(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends K> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "keySelector");
        return new d(charSequence, bxpVar);
    }

    @cka
    public static final <R> List<R> y(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        ArrayList arrayList = new ArrayList(charSequence.length());
        for (int i = 0; i < charSequence.length(); i++) {
            arrayList.add(bxpVar.invoke(Character.valueOf(charSequence.charAt(i))));
        }
        return arrayList;
    }

    @cka
    public static final <R> List<R> b(@cka CharSequence charSequence, @cka bya<? super Integer, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "transform");
        ArrayList arrayList = new ArrayList(charSequence.length());
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            char charAt = charSequence.charAt(i2);
            Integer valueOf = Integer.valueOf(i);
            i++;
            arrayList.add(byaVar.invoke(valueOf, Character.valueOf(charAt)));
        }
        return arrayList;
    }

    @cka
    public static final <R> List<R> c(@cka CharSequence charSequence, @cka bya<? super Integer, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "transform");
        ArrayList arrayList = new ArrayList();
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            int i3 = i2 + 1;
            R invoke = byaVar.invoke(Integer.valueOf(i2), Character.valueOf(charSequence.charAt(i)));
            if (invoke != null) {
                arrayList.add(invoke);
            }
            i++;
            i2 = i3;
        }
        return arrayList;
    }

    @cka
    public static final <R, C extends Collection<? super R>> C b(@cka CharSequence charSequence, @cka C c2, @cka bya<? super Integer, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(byaVar, "transform");
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            char charAt = charSequence.charAt(i2);
            Integer valueOf = Integer.valueOf(i);
            i++;
            c2.add(byaVar.invoke(valueOf, Character.valueOf(charAt)));
        }
        return c2;
    }

    @cka
    public static final <R> List<R> z(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < charSequence.length(); i++) {
            R invoke = bxpVar.invoke(Character.valueOf(charSequence.charAt(i)));
            if (invoke != null) {
                arrayList.add(invoke);
            }
        }
        return arrayList;
    }

    @cka
    public static final <R, C extends Collection<? super R>> C c(@cka CharSequence charSequence, @cka C c2, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(bxpVar, "transform");
        for (int i = 0; i < charSequence.length(); i++) {
            c2.add(bxpVar.invoke(Character.valueOf(charSequence.charAt(i))));
        }
        return c2;
    }

    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "Lkotlin/collections/CharIterator;", "invoke"}, k = 3)
    static final class h extends bzt implements bxo<kotlin.collections.s> {
        final /* synthetic */ CharSequence receiver$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        h(CharSequence charSequence) {
            super(0);
            this.receiver$0 = charSequence;
        }

        @Override // def.bxo
        @cka
        public final kotlin.collections.s invoke() {
            return p.C(this.receiver$0);
        }
    }

    @cka
    public static final Iterable<ai<Character>> T(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return new aj(new h(charSequence));
    }

    public static final boolean A(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            if (!bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return false;
            }
        }
        return true;
    }

    public static final boolean U(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return !(charSequence.length() == 0);
    }

    public static final boolean B(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            if (bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return true;
            }
        }
        return false;
    }

    @kotlin.internal.f
    private static final int V(@cka CharSequence charSequence) {
        return charSequence.length();
    }

    public static final int C(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            if (bxpVar.invoke(Character.valueOf(charSequence.charAt(i2))).booleanValue()) {
                i++;
            }
        }
        return i;
    }

    public static final <R> R a(@cka CharSequence charSequence, R r, @cka bya<? super R, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "operation");
        for (int i = 0; i < charSequence.length(); i++) {
            r = byaVar.invoke(r, Character.valueOf(charSequence.charAt(i)));
        }
        return r;
    }

    public static final <R> R a(@cka CharSequence charSequence, R r, @cka bye<? super Integer, ? super R, ? super Character, ? extends R> byeVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byeVar, "operation");
        R r2 = r;
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            char charAt = charSequence.charAt(i2);
            Integer valueOf = Integer.valueOf(i);
            i++;
            r2 = byeVar.invoke(valueOf, r2, Character.valueOf(charAt));
        }
        return r2;
    }

    public static final <R> R b(@cka CharSequence charSequence, R r, @cka bya<? super Character, ? super R, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "operation");
        for (int E = p.E(charSequence); E >= 0; E--) {
            r = byaVar.invoke(Character.valueOf(charSequence.charAt(E)), r);
        }
        return r;
    }

    public static final <R> R b(@cka CharSequence charSequence, R r, @cka bye<? super Integer, ? super Character, ? super R, ? extends R> byeVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byeVar, "operation");
        for (int E = p.E(charSequence); E >= 0; E--) {
            r = byeVar.invoke(Integer.valueOf(E), Character.valueOf(charSequence.charAt(E)), r);
        }
        return r;
    }

    public static final void D(@cka CharSequence charSequence, @cka bxp<? super Character, kotlin.aq> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "action");
        for (int i = 0; i < charSequence.length(); i++) {
            bxpVar.invoke(Character.valueOf(charSequence.charAt(i)));
        }
    }

    public static final void d(@cka CharSequence charSequence, @cka bya<? super Integer, ? super Character, kotlin.aq> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "action");
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            char charAt = charSequence.charAt(i2);
            Integer valueOf = Integer.valueOf(i);
            i++;
            byaVar.invoke(valueOf, Character.valueOf(charAt));
        }
    }

    @ckb
    public static final Character W(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                if (charAt < charAt2) {
                    charAt = charAt2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    @ckb
    public static final <R extends Comparable<? super R>> Character E(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "selector");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        R invoke = bxpVar.invoke(Character.valueOf(charAt));
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                R invoke2 = bxpVar.invoke(Character.valueOf(charAt2));
                if (invoke.compareTo(invoke2) < 0) {
                    charAt = charAt2;
                    invoke = invoke2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    @ckb
    public static final Character a(@cka CharSequence charSequence, @cka Comparator<? super Character> comparator) {
        bzs.j(charSequence, "$receiver");
        bzs.j(comparator, "comparator");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                if (comparator.compare(Character.valueOf(charAt), Character.valueOf(charAt2)) < 0) {
                    charAt = charAt2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    @ckb
    public static final Character X(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                if (charAt > charAt2) {
                    charAt = charAt2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    @ckb
    public static final <R extends Comparable<? super R>> Character F(@cka CharSequence charSequence, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "selector");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        R invoke = bxpVar.invoke(Character.valueOf(charAt));
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                R invoke2 = bxpVar.invoke(Character.valueOf(charAt2));
                if (invoke.compareTo(invoke2) > 0) {
                    charAt = charAt2;
                    invoke = invoke2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    @ckb
    public static final Character b(@cka CharSequence charSequence, @cka Comparator<? super Character> comparator) {
        bzs.j(charSequence, "$receiver");
        bzs.j(comparator, "comparator");
        int i = 1;
        if (charSequence.length() == 0) {
            return null;
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                char charAt2 = charSequence.charAt(i);
                if (comparator.compare(Character.valueOf(charAt), Character.valueOf(charAt2)) > 0) {
                    charAt = charAt2;
                }
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return Character.valueOf(charAt);
    }

    public static final boolean Y(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return charSequence.length() == 0;
    }

    public static final boolean G(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        for (int i = 0; i < charSequence.length(); i++) {
            if (bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).booleanValue()) {
                return false;
            }
        }
        return true;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <S extends CharSequence> S H(@cka S s, @cka bxp<? super Character, kotlin.aq> bxpVar) {
        bzs.j(s, "$receiver");
        bzs.j(bxpVar, "action");
        for (int i = 0; i < s.length(); i++) {
            bxpVar.invoke(Character.valueOf(s.charAt(i)));
        }
        return s;
    }

    public static final char e(@cka CharSequence charSequence, @cka bya<? super Character, ? super Character, Character> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "operation");
        int i = 1;
        if (charSequence.length() == 0) {
            throw new UnsupportedOperationException("Empty char sequence can't be reduced.");
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                charAt = byaVar.invoke(Character.valueOf(charAt), Character.valueOf(charSequence.charAt(i))).charValue();
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return charAt;
    }

    public static final char a(@cka CharSequence charSequence, @cka bye<? super Integer, ? super Character, ? super Character, Character> byeVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byeVar, "operation");
        int i = 1;
        if (charSequence.length() == 0) {
            throw new UnsupportedOperationException("Empty char sequence can't be reduced.");
        }
        char charAt = charSequence.charAt(0);
        int E = p.E(charSequence);
        if (1 <= E) {
            while (true) {
                charAt = byeVar.invoke(Integer.valueOf(i), Character.valueOf(charAt), Character.valueOf(charSequence.charAt(i))).charValue();
                if (i == E) {
                    break;
                }
                i++;
            }
        }
        return charAt;
    }

    public static final char f(@cka CharSequence charSequence, @cka bya<? super Character, ? super Character, Character> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "operation");
        int E = p.E(charSequence);
        if (E < 0) {
            throw new UnsupportedOperationException("Empty char sequence can't be reduced.");
        }
        char charAt = charSequence.charAt(E);
        for (int i = E - 1; i >= 0; i--) {
            charAt = byaVar.invoke(Character.valueOf(charSequence.charAt(i)), Character.valueOf(charAt)).charValue();
        }
        return charAt;
    }

    public static final char b(@cka CharSequence charSequence, @cka bye<? super Integer, ? super Character, ? super Character, Character> byeVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byeVar, "operation");
        int E = p.E(charSequence);
        if (E < 0) {
            throw new UnsupportedOperationException("Empty char sequence can't be reduced.");
        }
        char charAt = charSequence.charAt(E);
        for (int i = E - 1; i >= 0; i--) {
            charAt = byeVar.invoke(Integer.valueOf(i), Character.valueOf(charSequence.charAt(i)), Character.valueOf(charAt)).charValue();
        }
        return charAt;
    }

    public static final int I(@cka CharSequence charSequence, @cka bxp<? super Character, Integer> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "selector");
        int i = 0;
        for (int i2 = 0; i2 < charSequence.length(); i2++) {
            i += bxpVar.invoke(Character.valueOf(charSequence.charAt(i2))).intValue();
        }
        return i;
    }

    public static final double J(@cka CharSequence charSequence, @cka bxp<? super Character, Double> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "selector");
        double d2 = 0.0d;
        for (int i = 0; i < charSequence.length(); i++) {
            d2 += bxpVar.invoke(Character.valueOf(charSequence.charAt(i))).doubleValue();
        }
        return d2;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<String> k(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        return p.a(charSequence, i, i, true);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <R> List<R> c(@cka CharSequence charSequence, int i, @cka bxp<? super CharSequence, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        return p.a(charSequence, i, i, true, (bxp) bxpVar);
    }

    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\r\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "", "invoke"}, k = 3)
    static final class c extends bzt implements bxp<CharSequence, String> {
        public static final c INSTANCE = new c();

        c() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka CharSequence charSequence) {
            bzs.j(charSequence, "it");
            return charSequence.toString();
        }
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final ccq<String> l(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        return p.d(charSequence, i, c.INSTANCE);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <R> ccq<R> d(@cka CharSequence charSequence, int i, @cka bxp<? super CharSequence, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        return p.b(charSequence, i, i, true, (bxp) bxpVar);
    }

    @cka
    public static final kotlin.v<CharSequence, CharSequence> K(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            } else {
                sb2.append(charAt);
            }
        }
        return new kotlin.v<>(sb, sb2);
    }

    @cka
    public static final kotlin.v<String, String> k(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                sb.append(charAt);
            } else {
                sb2.append(charAt);
            }
        }
        return new kotlin.v<>(sb.toString(), sb2.toString());
    }

    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\r\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "", "invoke"}, k = 3)
    static final class e extends bzt implements bxp<CharSequence, String> {
        public static final e INSTANCE = new e();

        e() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka CharSequence charSequence) {
            bzs.j(charSequence, "it");
            return charSequence.toString();
        }
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static /* synthetic */ List a(CharSequence charSequence, int i, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 1;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, i, i2, z);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<String> a(@cka CharSequence charSequence, int i, int i2, boolean z) {
        bzs.j(charSequence, "$receiver");
        return p.a(charSequence, i, i2, z, e.INSTANCE);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static /* synthetic */ List a(CharSequence charSequence, int i, int i2, boolean z, bxp bxpVar, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 1;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, i, i2, z, bxpVar);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <R> List<R> a(@cka CharSequence charSequence, int i, int i2, boolean z, @cka bxp<? super CharSequence, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        bf.cu(i, i2);
        int length = charSequence.length();
        ArrayList arrayList = new ArrayList(((length + i2) - 1) / i2);
        int i3 = 0;
        while (i3 < length) {
            int i4 = i3 + i;
            if (i4 > length) {
                if (!z) {
                    break;
                }
                i4 = length;
            }
            arrayList.add(bxpVar.invoke(charSequence.subSequence(i3, i4)));
            i3 += i2;
        }
        return arrayList;
    }

    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\r\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "", "invoke"}, k = 3)
    static final class f extends bzt implements bxp<CharSequence, String> {
        public static final f INSTANCE = new f();

        f() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka CharSequence charSequence) {
            bzs.j(charSequence, "it");
            return charSequence.toString();
        }
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static /* synthetic */ ccq b(CharSequence charSequence, int i, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 1;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, i, i2, z);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final ccq<String> b(@cka CharSequence charSequence, int i, int i2, boolean z) {
        bzs.j(charSequence, "$receiver");
        return p.b(charSequence, i, i2, z, f.INSTANCE);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static /* synthetic */ ccq b(CharSequence charSequence, int i, int i2, boolean z, bxp bxpVar, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = 1;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, i, i2, z, bxpVar);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <R> ccq<R> b(@cka CharSequence charSequence, int i, int i2, boolean z, @cka bxp<? super CharSequence, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "transform");
        bf.cu(i, i2);
        return ccr.w(kotlin.collections.t.aw(ccb.a((cbv) (z ? p.D(charSequence) : ccb.cA(0, (charSequence.length() - i) + 1)), i2)), new g(charSequence, bxpVar, i));
    }

    /* JADX INFO: Add missing generic type declarations: [R] */
    /* compiled from: _Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0004\b\u0004\u0010\u0005"}, aMD = {"<anonymous>", "R", "index", "", "invoke", "(I)Ljava/lang/Object;"}, k = 3)
    static final class g<R> extends bzt implements bxp<Integer, R> {
        final /* synthetic */ int $size;
        final /* synthetic */ bxp $transform;
        final /* synthetic */ CharSequence receiver$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        g(CharSequence charSequence, bxp bxpVar, int i) {
            super(1);
            this.receiver$0 = charSequence;
            this.$transform = bxpVar;
            this.$size = i;
        }

        @Override // def.bxp
        public /* synthetic */ Object invoke(Integer num) {
            return invoke(num.intValue());
        }

        public final R invoke(int i) {
            return (R) this.$transform.invoke(this.receiver$0.subSequence(i, ccb.cC(this.$size + i, this.receiver$0.length())));
        }
    }

    @cka
    public static final <V> List<V> a(@cka CharSequence charSequence, @cka CharSequence charSequence2, @cka bya<? super Character, ? super Character, ? extends V> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        bzs.j(byaVar, "transform");
        int min = Math.min(charSequence.length(), charSequence2.length());
        ArrayList arrayList = new ArrayList(min);
        for (int i = 0; i < min; i++) {
            arrayList.add(byaVar.invoke(Character.valueOf(charSequence.charAt(i)), Character.valueOf(charSequence2.charAt(i))));
        }
        return arrayList;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <R> List<R> g(@cka CharSequence charSequence, @cka bya<? super Character, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(byaVar, "transform");
        int length = charSequence.length() - 1;
        if (length < 1) {
            return kotlin.collections.t.emptyList();
        }
        ArrayList arrayList = new ArrayList(length);
        int i = 0;
        while (i < length) {
            Character valueOf = Character.valueOf(charSequence.charAt(i));
            i++;
            arrayList.add(byaVar.invoke(valueOf, Character.valueOf(charSequence.charAt(i))));
        }
        return arrayList;
    }

    @cka
    public static final Iterable<Character> aa(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence instanceof String) {
            if (charSequence.length() == 0) {
                return kotlin.collections.t.emptyList();
            }
        }
        return new a(charSequence);
    }

    @cka
    public static final ccq<Character> ab(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        if (charSequence instanceof String) {
            if (charSequence.length() == 0) {
                return ccr.aQz();
            }
        }
        return new b(charSequence);
    }

    @kotlin.internal.f
    private static final Character d(@cka CharSequence charSequence, bxp<? super Character, Boolean> bxpVar) {
        for (int i = 0; i < charSequence.length(); i++) {
            char charAt = charSequence.charAt(i);
            if (bxpVar.invoke(Character.valueOf(charAt)).booleanValue()) {
                return Character.valueOf(charAt);
            }
        }
        return null;
    }

    @kotlin.internal.f
    private static final Character e(@cka CharSequence charSequence, bxp<? super Character, Boolean> bxpVar) {
        char charAt;
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                return null;
            }
            charAt = charSequence.charAt(length);
        } while (!bxpVar.invoke(Character.valueOf(charAt)).booleanValue());
        return Character.valueOf(charAt);
    }

    @cka
    public static final <C extends Appendable> C a(@cka CharSequence charSequence, @cka C c2, @cka bya<? super Integer, ? super Character, Boolean> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(byaVar, "predicate");
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            char charAt = charSequence.charAt(i);
            int i3 = i2 + 1;
            if (byaVar.invoke(Integer.valueOf(i2), Character.valueOf(charAt)).booleanValue()) {
                c2.append(charAt);
            }
            i++;
            i2 = i3;
        }
        return c2;
    }

    @cka
    public static final <R, C extends Collection<? super R>> C a(@cka CharSequence charSequence, @cka C c2, @cka bya<? super Integer, ? super Character, ? extends R> byaVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(byaVar, "transform");
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            int i3 = i2 + 1;
            R invoke = byaVar.invoke(Integer.valueOf(i2), Character.valueOf(charSequence.charAt(i)));
            if (invoke != null) {
                c2.add(invoke);
            }
            i++;
            i2 = i3;
        }
        return c2;
    }

    @cka
    public static final <R, C extends Collection<? super R>> C b(@cka CharSequence charSequence, @cka C c2, @cka bxp<? super Character, ? extends R> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(c2, "destination");
        bzs.j(bxpVar, "transform");
        for (int i = 0; i < charSequence.length(); i++) {
            R invoke = bxpVar.invoke(Character.valueOf(charSequence.charAt(i)));
            if (invoke != null) {
                c2.add(invoke);
            }
        }
        return c2;
    }

    @cka
    public static final List<kotlin.v<Character, Character>> d(@cka CharSequence charSequence, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        int min = Math.min(charSequence.length(), charSequence2.length());
        ArrayList arrayList = new ArrayList(min);
        for (int i = 0; i < min; i++) {
            arrayList.add(al.m(Character.valueOf(charSequence.charAt(i)), Character.valueOf(charSequence2.charAt(i))));
        }
        return arrayList;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final List<kotlin.v<Character, Character>> Z(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int length = charSequence.length() - 1;
        if (length < 1) {
            return kotlin.collections.t.emptyList();
        }
        ArrayList arrayList = new ArrayList(length);
        int i = 0;
        while (i < length) {
            char charAt = charSequence.charAt(i);
            i++;
            arrayList.add(al.m(Character.valueOf(charAt), Character.valueOf(charSequence.charAt(i))));
        }
        return arrayList;
    }
}
