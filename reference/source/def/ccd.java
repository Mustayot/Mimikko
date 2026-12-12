/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccd
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：_Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccd.smali
 * ========================================================================= */
package def;

import def.cbn;
import def.cbv;
import def.cby;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: _Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000b\n\u0002\b\u0002\n\u0002\u0010\u000f\n\u0002\b\u0002\n\u0002\u0010\u0005\n\u0002\u0010\u0006\n\u0002\u0010\u0007\n\u0002\u0010\b\n\u0002\u0010\t\n\u0002\u0010\n\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\f\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a'\u0010\u0000\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u0002*\u0002H\u00012\u0006\u0010\u0003\u001a\u0002H\u0001¢\u0006\u0002\u0010\u0004\u001a\u0012\u0010\u0000\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u0005\u001a\u0012\u0010\u0000\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\u0003\u001a\u00020\u0006\u001a\u0012\u0010\u0000\u001a\u00020\u0007*\u00020\u00072\u0006\u0010\u0003\u001a\u00020\u0007\u001a\u0012\u0010\u0000\u001a\u00020\b*\u00020\b2\u0006\u0010\u0003\u001a\u00020\b\u001a\u0012\u0010\u0000\u001a\u00020\t*\u00020\t2\u0006\u0010\u0003\u001a\u00020\t\u001a\u0012\u0010\u0000\u001a\u00020\n*\u00020\n2\u0006\u0010\u0003\u001a\u00020\n\u001a'\u0010\u000b\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u0002*\u0002H\u00012\u0006\u0010\f\u001a\u0002H\u0001¢\u0006\u0002\u0010\u0004\u001a\u0012\u0010\u000b\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\f\u001a\u00020\u0005\u001a\u0012\u0010\u000b\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\f\u001a\u00020\u0006\u001a\u0012\u0010\u000b\u001a\u00020\u0007*\u00020\u00072\u0006\u0010\f\u001a\u00020\u0007\u001a\u0012\u0010\u000b\u001a\u00020\b*\u00020\b2\u0006\u0010\f\u001a\u00020\b\u001a\u0012\u0010\u000b\u001a\u00020\t*\u00020\t2\u0006\u0010\f\u001a\u00020\t\u001a\u0012\u0010\u000b\u001a\u00020\n*\u00020\n2\u0006\u0010\f\u001a\u00020\n\u001a3\u0010\r\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u0002*\u0002H\u00012\b\u0010\u0003\u001a\u0004\u0018\u0001H\u00012\b\u0010\f\u001a\u0004\u0018\u0001H\u0001¢\u0006\u0002\u0010\u000e\u001a/\u0010\r\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u0002*\u0002H\u00012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0010H\u0007¢\u0006\u0002\u0010\u0011\u001a-\u0010\r\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u0002*\u0002H\u00012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0012¢\u0006\u0002\u0010\u0013\u001a\u001a\u0010\r\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\u0005\u001a\u001a\u0010\r\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\u0003\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\u0006\u001a\u001a\u0010\r\u001a\u00020\u0007*\u00020\u00072\u0006\u0010\u0003\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0007\u001a\u001a\u0010\r\u001a\u00020\b*\u00020\b2\u0006\u0010\u0003\u001a\u00020\b2\u0006\u0010\f\u001a\u00020\b\u001a\u0018\u0010\r\u001a\u00020\b*\u00020\b2\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\b0\u0012\u001a\u001a\u0010\r\u001a\u00020\t*\u00020\t2\u0006\u0010\u0003\u001a\u00020\t2\u0006\u0010\f\u001a\u00020\t\u001a\u0018\u0010\r\u001a\u00020\t*\u00020\t2\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\t0\u0012\u001a\u001a\u0010\r\u001a\u00020\n*\u00020\n2\u0006\u0010\u0003\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\n\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00050\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0087\u0002¢\u0006\u0002\b\u0017\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00050\u00122\u0006\u0010\u0016\u001a\u00020\u0007H\u0087\u0002¢\u0006\u0002\b\u0017\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00050\u00122\u0006\u0010\u0016\u001a\u00020\bH\u0087\u0002¢\u0006\u0002\b\u0017\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00050\u00122\u0006\u0010\u0016\u001a\u00020\tH\u0087\u0002¢\u0006\u0002\b\u0017\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00050\u00122\u0006\u0010\u0016\u001a\u00020\nH\u0087\u0002¢\u0006\u0002\b\u0017\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00060\u00122\u0006\u0010\u0016\u001a\u00020\u0005H\u0087\u0002¢\u0006\u0002\b\u0018\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00060\u00122\u0006\u0010\u0016\u001a\u00020\u0007H\u0087\u0002¢\u0006\u0002\b\u0018\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00060\u00122\u0006\u0010\u0016\u001a\u00020\bH\u0087\u0002¢\u0006\u0002\b\u0018\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00060\u00122\u0006\u0010\u0016\u001a\u00020\tH\u0087\u0002¢\u0006\u0002\b\u0018\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00060\u00122\u0006\u0010\u0016\u001a\u00020\nH\u0087\u0002¢\u0006\u0002\b\u0018\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00070\u00122\u0006\u0010\u0016\u001a\u00020\u0005H\u0087\u0002¢\u0006\u0002\b\u0019\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00070\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0087\u0002¢\u0006\u0002\b\u0019\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00070\u00122\u0006\u0010\u0016\u001a\u00020\bH\u0087\u0002¢\u0006\u0002\b\u0019\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00070\u00122\u0006\u0010\u0016\u001a\u00020\tH\u0087\u0002¢\u0006\u0002\b\u0019\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\u00070\u00122\u0006\u0010\u0016\u001a\u00020\nH\u0087\u0002¢\u0006\u0002\b\u0019\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\b0\u00122\u0006\u0010\u0016\u001a\u00020\u0005H\u0087\u0002¢\u0006\u0002\b\u001a\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\b0\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0087\u0002¢\u0006\u0002\b\u001a\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\b0\u00122\u0006\u0010\u0016\u001a\u00020\u0007H\u0087\u0002¢\u0006\u0002\b\u001a\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\b0\u00122\u0006\u0010\u0016\u001a\u00020\tH\u0087\u0002¢\u0006\u0002\b\u001a\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\b0\u00122\u0006\u0010\u0016\u001a\u00020\nH\u0087\u0002¢\u0006\u0002\b\u001a\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\t0\u00122\u0006\u0010\u0016\u001a\u00020\u0005H\u0087\u0002¢\u0006\u0002\b\u001b\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\t0\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0087\u0002¢\u0006\u0002\b\u001b\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\t0\u00122\u0006\u0010\u0016\u001a\u00020\u0007H\u0087\u0002¢\u0006\u0002\b\u001b\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\t0\u00122\u0006\u0010\u0016\u001a\u00020\bH\u0087\u0002¢\u0006\u0002\b\u001b\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\t0\u00122\u0006\u0010\u0016\u001a\u00020\nH\u0087\u0002¢\u0006\u0002\b\u001b\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\n0\u00122\u0006\u0010\u0016\u001a\u00020\u0005H\u0087\u0002¢\u0006\u0002\b\u001c\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\n0\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0087\u0002¢\u0006\u0002\b\u001c\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\n0\u00122\u0006\u0010\u0016\u001a\u00020\u0007H\u0087\u0002¢\u0006\u0002\b\u001c\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\n0\u00122\u0006\u0010\u0016\u001a\u00020\bH\u0087\u0002¢\u0006\u0002\b\u001c\u001a \u0010\u0014\u001a\u00020\u0015*\b\u0012\u0004\u0012\u00020\n0\u00122\u0006\u0010\u0016\u001a\u00020\tH\u0087\u0002¢\u0006\u0002\b\u001c\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\u00052\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020!*\u00020\"2\u0006\u0010\u001f\u001a\u00020\"H\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\b2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\b2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\b2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\b2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\t2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\t2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\t2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\t2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\n2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\n2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020 *\u00020\n2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u001e*\u00020\n2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\n\u0010#\u001a\u00020!*\u00020!\u001a\n\u0010#\u001a\u00020\u001e*\u00020\u001e\u001a\n\u0010#\u001a\u00020 *\u00020 \u001a\u0015\u0010$\u001a\u00020!*\u00020!2\u0006\u0010$\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010$\u001a\u00020\u001e*\u00020\u001e2\u0006\u0010$\u001a\u00020\bH\u0086\u0004\u001a\u0015\u0010$\u001a\u00020 *\u00020 2\u0006\u0010$\u001a\u00020\tH\u0086\u0004\u001a\u0013\u0010%\u001a\u0004\u0018\u00010\u0005*\u00020\u0006H\u0000¢\u0006\u0002\u0010&\u001a\u0013\u0010%\u001a\u0004\u0018\u00010\u0005*\u00020\u0007H\u0000¢\u0006\u0002\u0010'\u001a\u0013\u0010%\u001a\u0004\u0018\u00010\u0005*\u00020\bH\u0000¢\u0006\u0002\u0010(\u001a\u0013\u0010%\u001a\u0004\u0018\u00010\u0005*\u00020\tH\u0000¢\u0006\u0002\u0010)\u001a\u0013\u0010%\u001a\u0004\u0018\u00010\u0005*\u00020\nH\u0000¢\u0006\u0002\u0010*\u001a\u0013\u0010+\u001a\u0004\u0018\u00010\b*\u00020\u0006H\u0000¢\u0006\u0002\u0010,\u001a\u0013\u0010+\u001a\u0004\u0018\u00010\b*\u00020\u0007H\u0000¢\u0006\u0002\u0010-\u001a\u0013\u0010+\u001a\u0004\u0018\u00010\b*\u00020\tH\u0000¢\u0006\u0002\u0010.\u001a\u0013\u0010/\u001a\u0004\u0018\u00010\t*\u00020\u0006H\u0000¢\u0006\u0002\u00100\u001a\u0013\u0010/\u001a\u0004\u0018\u00010\t*\u00020\u0007H\u0000¢\u0006\u0002\u00101\u001a\u0013\u00102\u001a\u0004\u0018\u00010\n*\u00020\u0006H\u0000¢\u0006\u0002\u00103\u001a\u0013\u00102\u001a\u0004\u0018\u00010\n*\u00020\u0007H\u0000¢\u0006\u0002\u00104\u001a\u0013\u00102\u001a\u0004\u0018\u00010\n*\u00020\bH\u0000¢\u0006\u0002\u00105\u001a\u0013\u00102\u001a\u0004\u0018\u00010\n*\u00020\tH\u0000¢\u0006\u0002\u00106\u001a\u0015\u00107\u001a\u000208*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\u00052\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u00107\u001a\u00020:*\u00020\"2\u0006\u0010\u001f\u001a\u00020\"H\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\b2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\b2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\b2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\b2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\t2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\t2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\t2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\t2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\n2\u0006\u0010\u001f\u001a\u00020\u0005H\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\n2\u0006\u0010\u001f\u001a\u00020\bH\u0086\u0004\u001a\u0015\u00107\u001a\u000209*\u00020\n2\u0006\u0010\u001f\u001a\u00020\tH\u0086\u0004\u001a\u0015\u00107\u001a\u000208*\u00020\n2\u0006\u0010\u001f\u001a\u00020\nH\u0086\u0004¨\u0006;"}, aMD = {"coerceAtLeast", "T", "", "minimumValue", "(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ljava/lang/Comparable;", "", "", "", "", "", "", "coerceAtMost", "maximumValue", "coerceIn", "(Ljava/lang/Comparable;Ljava/lang/Comparable;Ljava/lang/Comparable;)Ljava/lang/Comparable;", "range", "Lkotlin/ranges/ClosedFloatingPointRange;", "(Ljava/lang/Comparable;Lkotlin/ranges/ClosedFloatingPointRange;)Ljava/lang/Comparable;", "Lkotlin/ranges/ClosedRange;", "(Ljava/lang/Comparable;Lkotlin/ranges/ClosedRange;)Ljava/lang/Comparable;", "contains", "", "value", "byteRangeContains", "doubleRangeContains", "floatRangeContains", "intRangeContains", "longRangeContains", "shortRangeContains", "downTo", "Lkotlin/ranges/IntProgression;", "to", "Lkotlin/ranges/LongProgression;", "Lkotlin/ranges/CharProgression;", "", "reversed", "step", "toByteExactOrNull", "(D)Ljava/lang/Byte;", "(F)Ljava/lang/Byte;", "(I)Ljava/lang/Byte;", "(J)Ljava/lang/Byte;", "(S)Ljava/lang/Byte;", "toIntExactOrNull", "(D)Ljava/lang/Integer;", "(F)Ljava/lang/Integer;", "(J)Ljava/lang/Integer;", "toLongExactOrNull", "(D)Ljava/lang/Long;", "(F)Ljava/lang/Long;", "toShortExactOrNull", "(D)Ljava/lang/Short;", "(F)Ljava/lang/Short;", "(I)Ljava/lang/Short;", "(J)Ljava/lang/Short;", "until", "Lkotlin/ranges/IntRange;", "Lkotlin/ranges/LongRange;", "Lkotlin/ranges/CharRange;", "kotlin-stdlib"}, aME = "kotlin/ranges/RangesKt", aMG = 1, k = 5)
/* loaded from: classes3.dex */
public class ccd extends ccc {
    public static final long E(long j, long j2) {
        return j < j2 ? j2 : j;
    }

    public static final long F(long j, long j2) {
        return j > j2 ? j2 : j;
    }

    public static final float ac(float f, float f2) {
        return f < f2 ? f2 : f;
    }

    public static final float ad(float f, float f2) {
        return f > f2 ? f2 : f;
    }

    public static final int cB(int i, int i2) {
        return i < i2 ? i2 : i;
    }

    public static final int cC(int i, int i2) {
        return i > i2 ? i2 : i;
    }

    public static final byte i(byte b, byte b2) {
        return b < b2 ? b2 : b;
    }

    public static final short i(short s, short s2) {
        return s < s2 ? s2 : s;
    }

    public static final byte j(byte b, byte b2) {
        return b > b2 ? b2 : b;
    }

    public static final short j(short s, short s2) {
        return s > s2 ? s2 : s;
    }

    public static final double s(double d, double d2) {
        return d < d2 ? d2 : d;
    }

    public static final double t(double d, double d2) {
        return d > d2 ? d2 : d;
    }

    @bwz(name = "intRangeContains")
    public static final boolean a(@cka cbt<Integer> cbtVar, byte b) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Integer.valueOf(b));
    }

    @bwz(name = "longRangeContains")
    public static final boolean b(@cka cbt<Long> cbtVar, byte b) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Long.valueOf(b));
    }

    @bwz(name = "shortRangeContains")
    public static final boolean c(@cka cbt<Short> cbtVar, byte b) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Short.valueOf(b));
    }

    @bwz(name = "doubleRangeContains")
    public static final boolean d(@cka cbt<Double> cbtVar, byte b) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Double.valueOf(b));
    }

    @bwz(name = "floatRangeContains")
    public static final boolean e(@cka cbt<Float> cbtVar, byte b) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Float.valueOf(b));
    }

    @bwz(name = "intRangeContains")
    public static final boolean a(@cka cbt<Integer> cbtVar, double d) {
        bzs.j(cbtVar, "$receiver");
        Integer Y = ccb.Y(d);
        if (Y != null) {
            return cbtVar.contains(Y);
        }
        return false;
    }

    @bwz(name = "longRangeContains")
    public static final boolean b(@cka cbt<Long> cbtVar, double d) {
        bzs.j(cbtVar, "$receiver");
        Long Z = ccb.Z(d);
        if (Z != null) {
            return cbtVar.contains(Z);
        }
        return false;
    }

    @bwz(name = "byteRangeContains")
    public static final boolean c(@cka cbt<Byte> cbtVar, double d) {
        bzs.j(cbtVar, "$receiver");
        Byte X = ccb.X(d);
        if (X != null) {
            return cbtVar.contains(X);
        }
        return false;
    }

    @bwz(name = "shortRangeContains")
    public static final boolean d(@cka cbt<Short> cbtVar, double d) {
        bzs.j(cbtVar, "$receiver");
        Short aa = ccb.aa(d);
        if (aa != null) {
            return cbtVar.contains(aa);
        }
        return false;
    }

    @bwz(name = "floatRangeContains")
    public static final boolean e(@cka cbt<Float> cbtVar, double d) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Float.valueOf((float) d));
    }

    @bwz(name = "intRangeContains")
    public static final boolean a(@cka cbt<Integer> cbtVar, float f) {
        bzs.j(cbtVar, "$receiver");
        Integer cr = ccb.cr(f);
        if (cr != null) {
            return cbtVar.contains(cr);
        }
        return false;
    }

    @bwz(name = "longRangeContains")
    public static final boolean b(@cka cbt<Long> cbtVar, float f) {
        bzs.j(cbtVar, "$receiver");
        Long cs = ccb.cs(f);
        if (cs != null) {
            return cbtVar.contains(cs);
        }
        return false;
    }

    @bwz(name = "byteRangeContains")
    public static final boolean c(@cka cbt<Byte> cbtVar, float f) {
        bzs.j(cbtVar, "$receiver");
        Byte cq = ccb.cq(f);
        if (cq != null) {
            return cbtVar.contains(cq);
        }
        return false;
    }

    @bwz(name = "shortRangeContains")
    public static final boolean d(@cka cbt<Short> cbtVar, float f) {
        bzs.j(cbtVar, "$receiver");
        Short ct = ccb.ct(f);
        if (ct != null) {
            return cbtVar.contains(ct);
        }
        return false;
    }

    @bwz(name = "doubleRangeContains")
    public static final boolean e(@cka cbt<Double> cbtVar, float f) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Double.valueOf(f));
    }

    @bwz(name = "longRangeContains")
    public static final boolean a(@cka cbt<Long> cbtVar, int i) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Long.valueOf(i));
    }

    @bwz(name = "byteRangeContains")
    public static final boolean b(@cka cbt<Byte> cbtVar, int i) {
        bzs.j(cbtVar, "$receiver");
        Byte rM = ccb.rM(i);
        if (rM != null) {
            return cbtVar.contains(rM);
        }
        return false;
    }

    @bwz(name = "shortRangeContains")
    public static final boolean c(@cka cbt<Short> cbtVar, int i) {
        bzs.j(cbtVar, "$receiver");
        Short rN = ccb.rN(i);
        if (rN != null) {
            return cbtVar.contains(rN);
        }
        return false;
    }

    @bwz(name = "doubleRangeContains")
    public static final boolean d(@cka cbt<Double> cbtVar, int i) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Double.valueOf(i));
    }

    @bwz(name = "floatRangeContains")
    public static final boolean e(@cka cbt<Float> cbtVar, int i) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Float.valueOf(i));
    }

    @bwz(name = "intRangeContains")
    public static final boolean a(@cka cbt<Integer> cbtVar, long j) {
        bzs.j(cbtVar, "$receiver");
        Integer dt = ccb.dt(j);
        if (dt != null) {
            return cbtVar.contains(dt);
        }
        return false;
    }

    @bwz(name = "byteRangeContains")
    public static final boolean b(@cka cbt<Byte> cbtVar, long j) {
        bzs.j(cbtVar, "$receiver");
        Byte ds = ccb.ds(j);
        if (ds != null) {
            return cbtVar.contains(ds);
        }
        return false;
    }

    @bwz(name = "shortRangeContains")
    public static final boolean c(@cka cbt<Short> cbtVar, long j) {
        bzs.j(cbtVar, "$receiver");
        Short du = ccb.du(j);
        if (du != null) {
            return cbtVar.contains(du);
        }
        return false;
    }

    @bwz(name = "doubleRangeContains")
    public static final boolean d(@cka cbt<Double> cbtVar, long j) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Double.valueOf(j));
    }

    @bwz(name = "floatRangeContains")
    public static final boolean e(@cka cbt<Float> cbtVar, long j) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Float.valueOf(j));
    }

    @bwz(name = "intRangeContains")
    public static final boolean a(@cka cbt<Integer> cbtVar, short s) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Integer.valueOf(s));
    }

    @bwz(name = "longRangeContains")
    public static final boolean b(@cka cbt<Long> cbtVar, short s) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Long.valueOf(s));
    }

    @bwz(name = "byteRangeContains")
    public static final boolean c(@cka cbt<Byte> cbtVar, short s) {
        bzs.j(cbtVar, "$receiver");
        Byte u = ccb.u(s);
        if (u != null) {
            return cbtVar.contains(u);
        }
        return false;
    }

    @bwz(name = "doubleRangeContains")
    public static final boolean d(@cka cbt<Double> cbtVar, short s) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Double.valueOf(s));
    }

    @bwz(name = "floatRangeContains")
    public static final boolean e(@cka cbt<Float> cbtVar, short s) {
        bzs.j(cbtVar, "$receiver");
        return cbtVar.contains(Float.valueOf(s));
    }

    @cka
    public static final cbv a(int i, byte b) {
        return cbv.dQg.G(i, b, -1);
    }

    @cka
    public static final cby a(long j, byte b) {
        return cby.dQm.j(j, b, -1L);
    }

    @cka
    public static final cbv g(byte b, byte b2) {
        return cbv.dQg.G(b, b2, -1);
    }

    @cka
    public static final cbv a(short s, byte b) {
        return cbv.dQg.G(s, b, -1);
    }

    @cka
    public static final cbn a(char c, char c2) {
        return cbn.dPV.a(c, c2, -1);
    }

    @cka
    public static final cbv cz(int i, int i2) {
        return cbv.dQg.G(i, i2, -1);
    }

    @cka
    public static final cby m(long j, int i) {
        return cby.dQm.j(j, i, -1L);
    }

    @cka
    public static final cbv e(byte b, int i) {
        return cbv.dQg.G(b, i, -1);
    }

    @cka
    public static final cbv c(short s, int i) {
        return cbv.dQg.G(s, i, -1);
    }

    @cka
    public static final cby p(int i, long j) {
        return cby.dQm.j(i, j, -1L);
    }

    @cka
    public static final cby C(long j, long j2) {
        return cby.dQm.j(j, j2, -1L);
    }

    @cka
    public static final cby a(byte b, long j) {
        return cby.dQm.j(b, j, -1L);
    }

    @cka
    public static final cby a(short s, long j) {
        return cby.dQm.j(s, j, -1L);
    }

    @cka
    public static final cbv a(int i, short s) {
        return cbv.dQg.G(i, s, -1);
    }

    @cka
    public static final cby a(long j, short s) {
        return cby.dQm.j(j, s, -1L);
    }

    @cka
    public static final cbv a(byte b, short s) {
        return cbv.dQg.G(b, s, -1);
    }

    @cka
    public static final cbv g(short s, short s2) {
        return cbv.dQg.G(s, s2, -1);
    }

    @cka
    public static final cbv a(@cka cbv cbvVar) {
        bzs.j(cbvVar, "$receiver");
        return cbv.dQg.G(cbvVar.getLast(), cbvVar.getFirst(), -cbvVar.aPt());
    }

    @cka
    public static final cby a(@cka cby cbyVar) {
        bzs.j(cbyVar, "$receiver");
        return cby.dQm.j(cbyVar.aPL(), cbyVar.aPK(), -cbyVar.aPM());
    }

    @cka
    public static final cbn a(@cka cbn cbnVar) {
        bzs.j(cbnVar, "$receiver");
        return cbn.dPV.a(cbnVar.aPs(), cbnVar.aPr(), -cbnVar.aPt());
    }

    @cka
    public static final cbv a(@cka cbv cbvVar, int i) {
        bzs.j(cbvVar, "$receiver");
        ccb.a(i > 0, Integer.valueOf(i));
        cbv.a aVar = cbv.dQg;
        int first = cbvVar.getFirst();
        int last = cbvVar.getLast();
        if (cbvVar.aPt() <= 0) {
            i = -i;
        }
        return aVar.G(first, last, i);
    }

    @cka
    public static final cby a(@cka cby cbyVar, long j) {
        bzs.j(cbyVar, "$receiver");
        ccb.a(j > 0, Long.valueOf(j));
        cby.a aVar = cby.dQm;
        long aPK = cbyVar.aPK();
        long aPL = cbyVar.aPL();
        if (cbyVar.aPM() <= 0) {
            j = -j;
        }
        return aVar.j(aPK, aPL, j);
    }

    @cka
    public static final cbn a(@cka cbn cbnVar, int i) {
        bzs.j(cbnVar, "$receiver");
        ccb.a(i > 0, Integer.valueOf(i));
        cbn.a aVar = cbn.dPV;
        char aPr = cbnVar.aPr();
        char aPs = cbnVar.aPs();
        if (cbnVar.aPt() <= 0) {
            i = -i;
        }
        return aVar.a(aPr, aPs, i);
    }

    @ckb
    public static final Byte rM(int i) {
        if (-128 <= i && 127 >= i) {
            return Byte.valueOf((byte) i);
        }
        return null;
    }

    @ckb
    public static final Byte ds(long j) {
        long j2 = 127;
        if (-128 <= j && j2 >= j) {
            return Byte.valueOf((byte) j);
        }
        return null;
    }

    @ckb
    public static final Byte u(short s) {
        short s2 = (short) 127;
        if (((short) (-128)) <= s && s2 >= s) {
            return Byte.valueOf((byte) s);
        }
        return null;
    }

    @ckb
    public static final Byte X(double d) {
        double d2 = 127;
        if (d < -128 || d > d2) {
            return null;
        }
        return Byte.valueOf((byte) d);
    }

    @ckb
    public static final Byte cq(float f) {
        float f2 = 127;
        if (f < -128 || f > f2) {
            return null;
        }
        return Byte.valueOf((byte) f);
    }

    @ckb
    public static final Integer dt(long j) {
        long j2 = Integer.MAX_VALUE;
        if (Integer.MIN_VALUE <= j && j2 >= j) {
            return Integer.valueOf((int) j);
        }
        return null;
    }

    @ckb
    public static final Integer Y(double d) {
        double d2 = Integer.MAX_VALUE;
        if (d < Integer.MIN_VALUE || d > d2) {
            return null;
        }
        return Integer.valueOf((int) d);
    }

    @ckb
    public static final Integer cr(float f) {
        float f2 = Integer.MAX_VALUE;
        if (f < Integer.MIN_VALUE || f > f2) {
            return null;
        }
        return Integer.valueOf((int) f);
    }

    @ckb
    public static final Long Z(double d) {
        double d2 = Long.MIN_VALUE;
        double d3 = bzw.MAX_VALUE;
        if (d < d2 || d > d3) {
            return null;
        }
        return Long.valueOf((long) d);
    }

    @ckb
    public static final Long cs(float f) {
        float f2 = Long.MIN_VALUE;
        float f3 = bzw.MAX_VALUE;
        if (f < f2 || f > f3) {
            return null;
        }
        return Long.valueOf((long) f);
    }

    @ckb
    public static final Short rN(int i) {
        if (-32768 <= i && 32767 >= i) {
            return Short.valueOf((short) i);
        }
        return null;
    }

    @ckb
    public static final Short du(long j) {
        long j2 = 32767;
        if (-32768 <= j && j2 >= j) {
            return Short.valueOf((short) j);
        }
        return null;
    }

    @ckb
    public static final Short aa(double d) {
        double d2 = 32767;
        if (d < -32768 || d > d2) {
            return null;
        }
        return Short.valueOf((short) d);
    }

    @ckb
    public static final Short ct(float f) {
        float f2 = 32767;
        if (f < -32768 || f > f2) {
            return null;
        }
        return Short.valueOf((short) f);
    }

    @cka
    public static final cbx b(int i, byte b) {
        return new cbx(i, b - 1);
    }

    @cka
    public static final cca b(long j, byte b) {
        return new cca(j, b - 1);
    }

    @cka
    public static final cbx h(byte b, byte b2) {
        return new cbx(b, b2 - 1);
    }

    @cka
    public static final cbx b(short s, byte b) {
        return new cbx(s, b - 1);
    }

    @cka
    public static final cbp b(char c, char c2) {
        if (c2 <= 0) {
            return cbp.dPY.aPA();
        }
        return new cbp(c, (char) (c2 - 1));
    }

    @cka
    public static final cbx cA(int i, int i2) {
        if (i2 <= Integer.MIN_VALUE) {
            return cbx.dQi.aPJ();
        }
        return new cbx(i, i2 - 1);
    }

    @cka
    public static final cca n(long j, int i) {
        return new cca(j, i - 1);
    }

    @cka
    public static final cbx f(byte b, int i) {
        if (i <= Integer.MIN_VALUE) {
            return cbx.dQi.aPJ();
        }
        return new cbx(b, i - 1);
    }

    @cka
    public static final cbx d(short s, int i) {
        if (i <= Integer.MIN_VALUE) {
            return cbx.dQi.aPJ();
        }
        return new cbx(s, i - 1);
    }

    @cka
    public static final cca q(int i, long j) {
        if (j <= Long.MIN_VALUE) {
            return cca.dQp.aPR();
        }
        return new cca(i, j - 1);
    }

    @cka
    public static final cca D(long j, long j2) {
        if (j2 <= Long.MIN_VALUE) {
            return cca.dQp.aPR();
        }
        return new cca(j, j2 - 1);
    }

    @cka
    public static final cca b(byte b, long j) {
        if (j <= Long.MIN_VALUE) {
            return cca.dQp.aPR();
        }
        return new cca(b, j - 1);
    }

    @cka
    public static final cca b(short s, long j) {
        if (j <= Long.MIN_VALUE) {
            return cca.dQp.aPR();
        }
        return new cca(s, j - 1);
    }

    @cka
    public static final cbx b(int i, short s) {
        return new cbx(i, s - 1);
    }

    @cka
    public static final cca b(long j, short s) {
        return new cca(j, s - 1);
    }

    @cka
    public static final cbx b(byte b, short s) {
        return new cbx(b, s - 1);
    }

    @cka
    public static final cbx h(short s, short s2) {
        return new cbx(s, s2 - 1);
    }

    @cka
    public static final <T extends Comparable<? super T>> T k(@cka T t, @cka T t2) {
        bzs.j(t, "$receiver");
        bzs.j(t2, "minimumValue");
        return t.compareTo(t2) < 0 ? t2 : t;
    }

    @cka
    public static final <T extends Comparable<? super T>> T l(@cka T t, @cka T t2) {
        bzs.j(t, "$receiver");
        bzs.j(t2, "maximumValue");
        return t.compareTo(t2) > 0 ? t2 : t;
    }

    @cka
    public static final <T extends Comparable<? super T>> T c(@cka T t, @ckb T t2, @ckb T t3) {
        bzs.j(t, "$receiver");
        if (t2 != null && t3 != null) {
            if (t2.compareTo(t3) > 0) {
                throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + t3 + " is less than minimum " + t2 + '.');
            }
            if (t.compareTo(t2) < 0) {
                return t2;
            }
            if (t.compareTo(t3) > 0) {
                return t3;
            }
        } else {
            if (t2 != null && t.compareTo(t2) < 0) {
                return t2;
            }
            if (t3 != null && t.compareTo(t3) > 0) {
                return t3;
            }
        }
        return t;
    }

    public static final byte c(byte b, byte b2, byte b3) {
        if (b2 <= b3) {
            return b < b2 ? b2 : b > b3 ? b3 : b;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + ((int) b3) + " is less than minimum " + ((int) b2) + '.');
    }

    public static final short c(short s, short s2, short s3) {
        if (s2 <= s3) {
            return s < s2 ? s2 : s > s3 ? s3 : s;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + ((int) s3) + " is less than minimum " + ((int) s2) + '.');
    }

    public static final int H(int i, int i2, int i3) {
        if (i2 <= i3) {
            return i < i2 ? i2 : i > i3 ? i3 : i;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + i3 + " is less than minimum " + i2 + '.');
    }

    public static final long k(long j, long j2, long j3) {
        if (j2 <= j3) {
            return j < j2 ? j2 : j > j3 ? j3 : j;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + j3 + " is less than minimum " + j2 + '.');
    }

    public static final float t(float f, float f2, float f3) {
        if (f2 <= f3) {
            return f < f2 ? f2 : f > f3 ? f3 : f;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + f3 + " is less than minimum " + f2 + '.');
    }

    public static final double e(double d, double d2, double d3) {
        if (d2 <= d3) {
            return d < d2 ? d2 : d > d3 ? d3 : d;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + d3 + " is less than minimum " + d2 + '.');
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T extends Comparable<? super T>> T a(@cka T t, @cka cbs<T> cbsVar) {
        bzs.j(t, "$receiver");
        bzs.j(cbsVar, "range");
        if (!cbsVar.isEmpty()) {
            return (!cbsVar.i(t, cbsVar.aPw()) || cbsVar.i(cbsVar.aPw(), t)) ? (!cbsVar.i(cbsVar.aPy(), t) || cbsVar.i(t, cbsVar.aPy())) ? t : cbsVar.aPy() : cbsVar.aPw();
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: " + cbsVar + '.');
    }

    @cka
    public static final <T extends Comparable<? super T>> T a(@cka T t, @cka cbt<T> cbtVar) {
        bzs.j(t, "$receiver");
        bzs.j(cbtVar, "range");
        if (cbtVar instanceof cbs) {
            return (T) ccb.a((Comparable) t, (cbs) cbtVar);
        }
        if (!cbtVar.isEmpty()) {
            return t.compareTo(cbtVar.aPw()) < 0 ? cbtVar.aPw() : t.compareTo(cbtVar.aPy()) > 0 ? cbtVar.aPy() : t;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: " + cbtVar + '.');
    }

    public static final int a(int i, @cka cbt<Integer> cbtVar) {
        bzs.j(cbtVar, "range");
        if (cbtVar instanceof cbs) {
            return ((Number) ccb.a(Integer.valueOf(i), (cbs<Integer>) cbtVar)).intValue();
        }
        if (!cbtVar.isEmpty()) {
            return i < cbtVar.aPw().intValue() ? cbtVar.aPw().intValue() : i > cbtVar.aPy().intValue() ? cbtVar.aPy().intValue() : i;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: " + cbtVar + '.');
    }

    public static final long a(long j, @cka cbt<Long> cbtVar) {
        bzs.j(cbtVar, "range");
        if (cbtVar instanceof cbs) {
            return ((Number) ccb.a(Long.valueOf(j), (cbs<Long>) cbtVar)).longValue();
        }
        if (!cbtVar.isEmpty()) {
            return j < cbtVar.aPw().longValue() ? cbtVar.aPw().longValue() : j > cbtVar.aPy().longValue() ? cbtVar.aPy().longValue() : j;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: " + cbtVar + '.');
    }
}
