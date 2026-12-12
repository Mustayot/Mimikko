package kotlin.text;

import com.alibaba.sdk.android.oss.common.RequestParameters;
import def.bxp;
import def.bya;
import def.bzs;
import def.bzt;
import def.cbx;
import def.ccb;
import def.ccq;
import def.ccr;
import def.cka;
import def.ckb;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.ab;
import kotlin.al;
import kotlin.an;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Strings.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\r\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\f\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u001e\n\u0002\b\f\n\u0002\u0010\u0019\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\b\n\u0002\u0010\u0011\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u001b\u001a\u001c\u0010\t\u001a\u00020\n*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u00022\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u001c\u0010\u000e\u001a\u00020\n*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u00022\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u001f\u0010\u000f\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\f\u001a\u00020\rH\u0087\u0002\u001a\u001f\u0010\u000f\u001a\u00020\r*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u00022\b\b\u0002\u0010\f\u001a\u00020\rH\u0087\u0002\u001a\u0015\u0010\u000f\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u0013H\u0087\n\u001a\u001c\u0010\u0014\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u001c\u0010\u0014\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00022\b\b\u0002\u0010\f\u001a\u00020\r\u001a:\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\n\u0018\u00010\u0017*\u00020\u00022\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001aE\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\n\u0018\u00010\u0017*\u00020\u00022\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\u00192\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\rH\u0002¢\u0006\u0002\b\u001c\u001a:\u0010\u001d\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\n\u0018\u00010\u0017*\u00020\u00022\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u0012\u0010\u001e\u001a\u00020\r*\u00020\u00022\u0006\u0010\u001f\u001a\u00020\u0006\u001a&\u0010 \u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a;\u0010 \u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u001b\u001a\u00020\rH\u0002¢\u0006\u0002\b\"\u001a&\u0010 \u001a\u00020\u0006*\u00020\u00022\u0006\u0010#\u001a\u00020\n2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a&\u0010$\u001a\u00020\u0006*\u00020\u00022\u0006\u0010%\u001a\u00020&2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a,\u0010$\u001a\u00020\u0006*\u00020\u00022\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a\r\u0010'\u001a\u00020\r*\u00020\u0002H\u0087\b\u001a\r\u0010(\u001a\u00020\r*\u00020\u0002H\u0087\b\u001a\r\u0010)\u001a\u00020\r*\u00020\u0002H\u0087\b\u001a \u0010*\u001a\u00020\r*\u0004\u0018\u00010\u0002H\u0087\b\u0082\u0002\u000e\n\f\b\u0000\u0012\u0002\u0018\u0001\u001a\u0004\b\u0003\u0010\u0000\u001a \u0010+\u001a\u00020\r*\u0004\u0018\u00010\u0002H\u0087\b\u0082\u0002\u000e\n\f\b\u0000\u0012\u0002\u0018\u0001\u001a\u0004\b\u0003\u0010\u0000\u001a\r\u0010,\u001a\u00020-*\u00020\u0002H\u0086\u0002\u001a&\u0010.\u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a&\u0010.\u001a\u00020\u0006*\u00020\u00022\u0006\u0010#\u001a\u00020\n2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a&\u0010/\u001a\u00020\u0006*\u00020\u00022\u0006\u0010%\u001a\u00020&2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a,\u0010/\u001a\u00020\u0006*\u00020\u00022\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u0010\u00100\u001a\b\u0012\u0004\u0012\u00020\n01*\u00020\u0002\u001a\u0010\u00102\u001a\b\u0012\u0004\u0012\u00020\n03*\u00020\u0002\u001a\u0015\u00104\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u0013H\u0087\f\u001a\u000f\u00105\u001a\u00020\n*\u0004\u0018\u00010\nH\u0087\b\u001a\u001c\u00106\u001a\u00020\u0002*\u00020\u00022\u0006\u00107\u001a\u00020\u00062\b\b\u0002\u00108\u001a\u00020\u0011\u001a\u001c\u00106\u001a\u00020\n*\u00020\n2\u0006\u00107\u001a\u00020\u00062\b\b\u0002\u00108\u001a\u00020\u0011\u001a\u001c\u00109\u001a\u00020\u0002*\u00020\u00022\u0006\u00107\u001a\u00020\u00062\b\b\u0002\u00108\u001a\u00020\u0011\u001a\u001c\u00109\u001a\u00020\n*\u00020\n2\u0006\u00107\u001a\u00020\u00062\b\b\u0002\u00108\u001a\u00020\u0011\u001aG\u0010:\u001a\b\u0012\u0004\u0012\u00020\u000101*\u00020\u00022\u000e\u0010;\u001a\n\u0012\u0006\b\u0001\u0012\u00020\n0<2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006H\u0002¢\u0006\u0004\b>\u0010?\u001a=\u0010:\u001a\b\u0012\u0004\u0012\u00020\u000101*\u00020\u00022\u0006\u0010;\u001a\u00020&2\b\b\u0002\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006H\u0002¢\u0006\u0002\b>\u001a4\u0010@\u001a\u00020\r*\u00020\u00022\u0006\u0010A\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010B\u001a\u00020\u00062\u0006\u00107\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\rH\u0000\u001a\u0012\u0010C\u001a\u00020\u0002*\u00020\u00022\u0006\u0010D\u001a\u00020\u0002\u001a\u0012\u0010C\u001a\u00020\n*\u00020\n2\u0006\u0010D\u001a\u00020\u0002\u001a\u001a\u0010E\u001a\u00020\u0002*\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u0006\u001a\u0012\u0010E\u001a\u00020\u0002*\u00020\u00022\u0006\u0010F\u001a\u00020\u0001\u001a\u001d\u0010E\u001a\u00020\n*\u00020\n2\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u0006H\u0087\b\u001a\u0015\u0010E\u001a\u00020\n*\u00020\n2\u0006\u0010F\u001a\u00020\u0001H\u0087\b\u001a\u0012\u0010G\u001a\u00020\u0002*\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0002\u001a\u0012\u0010G\u001a\u00020\n*\u00020\n2\u0006\u0010\u0015\u001a\u00020\u0002\u001a\u0012\u0010H\u001a\u00020\u0002*\u00020\u00022\u0006\u0010I\u001a\u00020\u0002\u001a\u001a\u0010H\u001a\u00020\u0002*\u00020\u00022\u0006\u0010D\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0002\u001a\u0012\u0010H\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u0002\u001a\u001a\u0010H\u001a\u00020\n*\u00020\n2\u0006\u0010D\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0002\u001a+\u0010J\u001a\u00020\n*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u00132\u0014\b\b\u0010K\u001a\u000e\u0012\u0004\u0012\u00020M\u0012\u0004\u0012\u00020\u00020LH\u0087\b\u001a\u001d\u0010J\u001a\u00020\n*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010N\u001a\u00020\nH\u0087\b\u001a$\u0010O\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010O\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010Q\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010Q\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010R\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010R\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010S\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a$\u0010S\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\u0006\u0010N\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001d\u0010T\u001a\u00020\n*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010N\u001a\u00020\nH\u0087\b\u001a\"\u0010U\u001a\u00020\u0002*\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u00062\u0006\u0010N\u001a\u00020\u0002\u001a\u001a\u0010U\u001a\u00020\u0002*\u00020\u00022\u0006\u0010F\u001a\u00020\u00012\u0006\u0010N\u001a\u00020\u0002\u001a%\u0010U\u001a\u00020\n*\u00020\n2\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010!\u001a\u00020\u00062\u0006\u0010N\u001a\u00020\u0002H\u0087\b\u001a\u001d\u0010U\u001a\u00020\n*\u00020\n2\u0006\u0010F\u001a\u00020\u00012\u0006\u0010N\u001a\u00020\u0002H\u0087\b\u001a=\u0010V\u001a\b\u0012\u0004\u0012\u00020\n03*\u00020\u00022\u0012\u0010;\u001a\n\u0012\u0006\b\u0001\u0012\u00020\n0<\"\u00020\n2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006¢\u0006\u0002\u0010W\u001a0\u0010V\u001a\b\u0012\u0004\u0012\u00020\n03*\u00020\u00022\n\u0010;\u001a\u00020&\"\u00020\u00112\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006\u001a/\u0010V\u001a\b\u0012\u0004\u0012\u00020\n03*\u00020\u00022\u0006\u0010I\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010=\u001a\u00020\u0006H\u0002¢\u0006\u0002\bX\u001a%\u0010V\u001a\b\u0012\u0004\u0012\u00020\n03*\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010=\u001a\u00020\u0006H\u0087\b\u001a=\u0010Y\u001a\b\u0012\u0004\u0012\u00020\n01*\u00020\u00022\u0012\u0010;\u001a\n\u0012\u0006\b\u0001\u0012\u00020\n0<\"\u00020\n2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006¢\u0006\u0002\u0010Z\u001a0\u0010Y\u001a\b\u0012\u0004\u0012\u00020\n01*\u00020\u00022\n\u0010;\u001a\u00020&\"\u00020\u00112\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010=\u001a\u00020\u0006\u001a\u001c\u0010[\u001a\u00020\r*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u001c\u0010[\u001a\u00020\r*\u00020\u00022\u0006\u0010D\u001a\u00020\u00022\b\b\u0002\u0010\f\u001a\u00020\r\u001a$\u0010[\u001a\u00020\r*\u00020\u00022\u0006\u0010D\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010\f\u001a\u00020\r\u001a\u0012\u0010\\\u001a\u00020\u0002*\u00020\u00022\u0006\u0010F\u001a\u00020\u0001\u001a\u001d\u0010\\\u001a\u00020\u0002*\u00020\n2\u0006\u0010]\u001a\u00020\u00062\u0006\u0010^\u001a\u00020\u0006H\u0087\b\u001a\u001f\u0010_\u001a\u00020\n*\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u00062\b\b\u0002\u0010!\u001a\u00020\u0006H\u0087\b\u001a\u0012\u0010_\u001a\u00020\n*\u00020\u00022\u0006\u0010F\u001a\u00020\u0001\u001a\u0012\u0010_\u001a\u00020\n*\u00020\n2\u0006\u0010F\u001a\u00020\u0001\u001a\u001c\u0010`\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010`\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010a\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010a\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010b\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010b\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010c\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\u00112\b\b\u0002\u0010P\u001a\u00020\n\u001a\u001c\u0010c\u001a\u00020\n*\u00020\n2\u0006\u0010I\u001a\u00020\n2\b\b\u0002\u0010P\u001a\u00020\n\u001a\n\u0010d\u001a\u00020\u0002*\u00020\u0002\u001a!\u0010d\u001a\u00020\u0002*\u00020\u00022\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010d\u001a\u00020\u0002*\u00020\u00022\n\u0010%\u001a\u00020&\"\u00020\u0011\u001a\r\u0010d\u001a\u00020\n*\u00020\nH\u0087\b\u001a!\u0010d\u001a\u00020\n*\u00020\n2\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010d\u001a\u00020\n*\u00020\n2\n\u0010%\u001a\u00020&\"\u00020\u0011\u001a\n\u0010f\u001a\u00020\u0002*\u00020\u0002\u001a!\u0010f\u001a\u00020\u0002*\u00020\u00022\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010f\u001a\u00020\u0002*\u00020\u00022\n\u0010%\u001a\u00020&\"\u00020\u0011\u001a\r\u0010f\u001a\u00020\n*\u00020\nH\u0087\b\u001a!\u0010f\u001a\u00020\n*\u00020\n2\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010f\u001a\u00020\n*\u00020\n2\n\u0010%\u001a\u00020&\"\u00020\u0011\u001a\n\u0010g\u001a\u00020\u0002*\u00020\u0002\u001a!\u0010g\u001a\u00020\u0002*\u00020\u00022\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010g\u001a\u00020\u0002*\u00020\u00022\n\u0010%\u001a\u00020&\"\u00020\u0011\u001a\r\u0010g\u001a\u00020\n*\u00020\nH\u0087\b\u001a!\u0010g\u001a\u00020\n*\u00020\n2\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\r0LH\u0086\b\u001a\u0016\u0010g\u001a\u00020\n*\u00020\n2\n\u0010%\u001a\u00020&\"\u00020\u0011\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0003\u0010\u0004\"\u0015\u0010\u0005\u001a\u00020\u0006*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0007\u0010\b¨\u0006h"}, aMD = {"indices", "Lkotlin/ranges/IntRange;", "", "getIndices", "(Ljava/lang/CharSequence;)Lkotlin/ranges/IntRange;", "lastIndex", "", "getLastIndex", "(Ljava/lang/CharSequence;)I", "commonPrefixWith", "", "other", "ignoreCase", "", "commonSuffixWith", "contains", "char", "", "regex", "Lkotlin/text/Regex;", "endsWith", "suffix", "findAnyOf", "Lkotlin/Pair;", "strings", "", "startIndex", "last", "findAnyOf$StringsKt__StringsKt", "findLastAnyOf", "hasSurrogatePairAt", "index", "indexOf", "endIndex", "indexOf$StringsKt__StringsKt", "string", "indexOfAny", "chars", "", "isEmpty", "isNotBlank", "isNotEmpty", "isNullOrBlank", "isNullOrEmpty", "iterator", "Lkotlin/collections/CharIterator;", "lastIndexOf", "lastIndexOfAny", "lineSequence", "Lkotlin/sequences/Sequence;", "lines", "", "matches", "orEmpty", "padEnd", "length", "padChar", "padStart", "rangesDelimitedBy", "delimiters", "", "limit", "rangesDelimitedBy$StringsKt__StringsKt", "(Ljava/lang/CharSequence;[Ljava/lang/String;IZI)Lkotlin/sequences/Sequence;", "regionMatchesImpl", "thisOffset", "otherOffset", "removePrefix", "prefix", "removeRange", "range", "removeSuffix", "removeSurrounding", RequestParameters.DELIMITER, "replace", "transform", "Lkotlin/Function1;", "Lkotlin/text/MatchResult;", "replacement", "replaceAfter", "missingDelimiterValue", "replaceAfterLast", "replaceBefore", "replaceBeforeLast", "replaceFirst", "replaceRange", "split", "(Ljava/lang/CharSequence;[Ljava/lang/String;ZI)Ljava/util/List;", "split$StringsKt__StringsKt", "splitToSequence", "(Ljava/lang/CharSequence;[Ljava/lang/String;ZI)Lkotlin/sequences/Sequence;", "startsWith", "subSequence", "start", "end", "substring", "substringAfter", "substringAfterLast", "substringBefore", "substringBeforeLast", "trim", "predicate", "trimEnd", "trimStart", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class w extends v {
    @kotlin.internal.f
    private static final String nT(@ckb String str) {
        return str != null ? str : "";
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            boolean booleanValue = bxpVar.invoke(Character.valueOf(charSequence.charAt(!z ? i : length))).booleanValue();
            if (z) {
                if (!booleanValue) {
                    break;
                }
                length--;
            } else if (booleanValue) {
                i++;
            } else {
                z = true;
            }
        }
        return charSequence.subSequence(i, length + 1);
    }

    @cka
    public static final String b(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        String str2 = str;
        int length = str2.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            boolean booleanValue = bxpVar.invoke(Character.valueOf(str2.charAt(!z ? i : length))).booleanValue();
            if (z) {
                if (!booleanValue) {
                    break;
                }
                length--;
            } else if (booleanValue) {
                i++;
            } else {
                z = true;
            }
        }
        return str2.subSequence(i, length + 1).toString();
    }

    @cka
    public static final CharSequence b(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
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
    public static final String c(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        String str2;
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        String str3 = str;
        int length = str3.length();
        int i = 0;
        while (true) {
            if (i < length) {
                if (!bxpVar.invoke(Character.valueOf(str3.charAt(i))).booleanValue()) {
                    str2 = str3.subSequence(i, str3.length());
                    break;
                }
                i++;
            } else {
                break;
            }
        }
        return str2.toString();
    }

    @cka
    public static final CharSequence c(@cka CharSequence charSequence, @cka bxp<? super Character, Boolean> bxpVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(bxpVar, "predicate");
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                return "";
            }
        } while (bxpVar.invoke(Character.valueOf(charSequence.charAt(length))).booleanValue());
        return charSequence.subSequence(0, length + 1).toString();
    }

    @cka
    public static final String d(@cka String str, @cka bxp<? super Character, Boolean> bxpVar) {
        String str2;
        bzs.j(str, "$receiver");
        bzs.j(bxpVar, "predicate");
        String str3 = str;
        int length = str3.length();
        while (true) {
            length--;
            if (length >= 0) {
                if (!bxpVar.invoke(Character.valueOf(str3.charAt(length))).booleanValue()) {
                    str2 = str3.subSequence(0, length + 1).toString();
                    break;
                }
            } else {
                break;
            }
        }
        return str2.toString();
    }

    @kotlin.internal.f
    private static final String nQ(@cka String str) {
        if (str != null) {
            return p.trim(str).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @kotlin.internal.f
    private static final String nR(@cka String str) {
        if (str != null) {
            return p.w(str).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @kotlin.internal.f
    private static final String nS(@cka String str) {
        if (str != null) {
            return p.x(str).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static /* synthetic */ CharSequence a(CharSequence charSequence, int i, char c2, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            c2 = ' ';
        }
        return p.a(charSequence, i, c2);
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, int i, char c2) {
        bzs.j(charSequence, "$receiver");
        if (i < 0) {
            throw new IllegalArgumentException("Desired length " + i + " is less than zero.");
        }
        if (i <= charSequence.length()) {
            return charSequence.subSequence(0, charSequence.length());
        }
        StringBuilder sb = new StringBuilder(i);
        int length = i - charSequence.length();
        int i2 = 1;
        if (1 <= length) {
            while (true) {
                sb.append(c2);
                if (i2 == length) {
                    break;
                }
                i2++;
            }
        }
        sb.append(charSequence);
        return sb;
    }

    @cka
    public static /* synthetic */ String a(String str, int i, char c2, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            c2 = ' ';
        }
        return p.b(str, i, c2);
    }

    @cka
    public static final String b(@cka String str, int i, char c2) {
        bzs.j(str, "$receiver");
        return p.a((CharSequence) str, i, c2).toString();
    }

    @cka
    public static /* synthetic */ CharSequence b(CharSequence charSequence, int i, char c2, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            c2 = ' ';
        }
        return p.b(charSequence, i, c2);
    }

    @cka
    public static final CharSequence b(@cka CharSequence charSequence, int i, char c2) {
        bzs.j(charSequence, "$receiver");
        if (i < 0) {
            throw new IllegalArgumentException("Desired length " + i + " is less than zero.");
        }
        if (i <= charSequence.length()) {
            return charSequence.subSequence(0, charSequence.length());
        }
        StringBuilder sb = new StringBuilder(i);
        sb.append(charSequence);
        int length = i - charSequence.length();
        int i2 = 1;
        if (1 <= length) {
            while (true) {
                sb.append(c2);
                if (i2 == length) {
                    break;
                }
                i2++;
            }
        }
        return sb;
    }

    @cka
    public static /* synthetic */ String b(String str, int i, char c2, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            c2 = ' ';
        }
        return p.c(str, i, c2);
    }

    @cka
    public static final String c(@cka String str, int i, char c2) {
        bzs.j(str, "$receiver");
        return p.b((CharSequence) str, i, c2).toString();
    }

    @kotlin.internal.f
    private static final boolean y(@ckb CharSequence charSequence) {
        return charSequence == null || charSequence.length() == 0;
    }

    @kotlin.internal.f
    private static final boolean isEmpty(@cka CharSequence charSequence) {
        return charSequence.length() == 0;
    }

    @kotlin.internal.f
    private static final boolean z(@cka CharSequence charSequence) {
        return charSequence.length() > 0;
    }

    @kotlin.internal.f
    private static final boolean A(@cka CharSequence charSequence) {
        return !p.v(charSequence);
    }

    @kotlin.internal.f
    private static final boolean B(@ckb CharSequence charSequence) {
        return charSequence == null || p.v(charSequence);
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\f\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\t\u0010\u0005\u001a\u00020\u0006H\u0096\u0002J\b\u0010\u0007\u001a\u00020\bH\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\t"}, aMD = {"kotlin/text/StringsKt__StringsKt$iterator$1", "Lkotlin/collections/CharIterator;", "(Ljava/lang/CharSequence;)V", "index", "", "hasNext", "", "nextChar", "", "kotlin-stdlib"}, k = 1)
    /* loaded from: classes2.dex */
    public static final class a extends kotlin.collections.s {
        private int index;
        final /* synthetic */ CharSequence receiver$0;

        a(CharSequence charSequence) {
            this.receiver$0 = charSequence;
        }

        @Override // kotlin.collections.s
        public char aNk() {
            CharSequence charSequence = this.receiver$0;
            int i = this.index;
            this.index = i + 1;
            return charSequence.charAt(i);
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.index < this.receiver$0.length();
        }
    }

    @cka
    public static final kotlin.collections.s C(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return new a(charSequence);
    }

    @cka
    public static final cbx D(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return new cbx(0, charSequence.length() - 1);
    }

    public static final int E(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return charSequence.length() - 1;
    }

    public static final boolean c(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        return i >= 0 && charSequence.length() + (-2) >= i && Character.isHighSurrogate(charSequence.charAt(i)) && Character.isLowSurrogate(charSequence.charAt(i + 1));
    }

    @cka
    public static final String b(@cka String str, @cka cbx cbxVar) {
        bzs.j(str, "$receiver");
        bzs.j(cbxVar, "range");
        String substring = str.substring(cbxVar.aPw().intValue(), cbxVar.aPy().intValue() + 1);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka cbx cbxVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cbxVar, "range");
        return charSequence.subSequence(cbxVar.aPw().intValue(), cbxVar.aPy().intValue() + 1);
    }

    @kotlin.b(aMv = @ab(aMH = "subSequence(startIndex = start, endIndex = end)", aMI = {}), message = "Use parameters named startIndex and endIndex.")
    @kotlin.internal.f
    private static final CharSequence o(@cka String str, int i, int i2) {
        return str.subSequence(i, i2);
    }

    @kotlin.internal.f
    static /* synthetic */ String a(CharSequence charSequence, int i, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i2 = charSequence.length();
        }
        return charSequence.subSequence(i, i2).toString();
    }

    @kotlin.internal.f
    private static final String substring(@cka CharSequence charSequence, int i, int i2) {
        return charSequence.subSequence(i, i2).toString();
    }

    @cka
    public static final String b(@cka CharSequence charSequence, @cka cbx cbxVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cbxVar, "range");
        return charSequence.subSequence(cbxVar.aPw().intValue(), cbxVar.aPy().intValue() + 1).toString();
    }

    @cka
    public static /* synthetic */ String a(String str, char c2, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = str;
        }
        return p.a(str, c2, str2);
    }

    @cka
    public static final String a(@cka String str, char c2, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "missingDelimiterValue");
        int a2 = p.a((CharSequence) str, c2, 0, false, 6, (Object) null);
        if (a2 == -1) {
            return str2;
        }
        String substring = str.substring(0, a2);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String b(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str3 = str;
        }
        return p.p(str, str2, str3);
    }

    @cka
    public static final String p(@cka String str, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "missingDelimiterValue");
        int a2 = p.a((CharSequence) str, str2, 0, false, 6, (Object) null);
        if (a2 == -1) {
            return str3;
        }
        String substring = str.substring(0, a2);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String b(String str, char c2, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = str;
        }
        return p.b(str, c2, str2);
    }

    @cka
    public static final String b(@cka String str, char c2, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "missingDelimiterValue");
        int a2 = p.a((CharSequence) str, c2, 0, false, 6, (Object) null);
        if (a2 == -1) {
            return str2;
        }
        String substring = str.substring(a2 + 1, str.length());
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String c(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str3 = str;
        }
        return p.q(str, str2, str3);
    }

    @cka
    public static final String q(@cka String str, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "missingDelimiterValue");
        int a2 = p.a((CharSequence) str, str2, 0, false, 6, (Object) null);
        if (a2 == -1) {
            return str3;
        }
        String substring = str.substring(a2 + str2.length(), str.length());
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String c(String str, char c2, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = str;
        }
        return p.c(str, c2, str2);
    }

    @cka
    public static final String c(@cka String str, char c2, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "missingDelimiterValue");
        int b2 = p.b((CharSequence) str, c2, 0, false, 6, (Object) null);
        if (b2 == -1) {
            return str2;
        }
        String substring = str.substring(0, b2);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String d(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str3 = str;
        }
        return p.r(str, str2, str3);
    }

    @cka
    public static final String r(@cka String str, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "missingDelimiterValue");
        int b2 = p.b((CharSequence) str, str2, 0, false, 6, (Object) null);
        if (b2 == -1) {
            return str3;
        }
        String substring = str.substring(0, b2);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String d(String str, char c2, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = str;
        }
        return p.d(str, c2, str2);
    }

    @cka
    public static final String d(@cka String str, char c2, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "missingDelimiterValue");
        int b2 = p.b((CharSequence) str, c2, 0, false, 6, (Object) null);
        if (b2 == -1) {
            return str2;
        }
        String substring = str.substring(b2 + 1, str.length());
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static /* synthetic */ String e(String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str3 = str;
        }
        return p.s(str, str2, str3);
    }

    @cka
    public static final String s(@cka String str, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "missingDelimiterValue");
        int b2 = p.b((CharSequence) str, str2, 0, false, 6, (Object) null);
        if (b2 == -1) {
            return str3;
        }
        String substring = str.substring(b2 + str2.length(), str.length());
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, int i, int i2, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "replacement");
        if (i2 < i) {
            throw new IndexOutOfBoundsException("End index (" + i2 + ") is less than start index (" + i + ").");
        }
        StringBuilder sb = new StringBuilder();
        sb.append(charSequence, 0, i);
        sb.append(charSequence2);
        sb.append(charSequence, i2, charSequence.length());
        return sb;
    }

    @kotlin.internal.f
    private static final String a(@cka String str, int i, int i2, CharSequence charSequence) {
        if (str != null) {
            return p.a((CharSequence) str, i, i2, charSequence).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka cbx cbxVar, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cbxVar, "range");
        bzs.j(charSequence2, "replacement");
        return p.a(charSequence, cbxVar.aPw().intValue(), cbxVar.aPy().intValue() + 1, charSequence2);
    }

    @kotlin.internal.f
    private static final String a(@cka String str, cbx cbxVar, CharSequence charSequence) {
        if (str != null) {
            return p.a((CharSequence) str, cbxVar, charSequence).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, int i, int i2) {
        bzs.j(charSequence, "$receiver");
        if (i2 >= i) {
            if (i2 == i) {
                return charSequence.subSequence(0, charSequence.length());
            }
            StringBuilder sb = new StringBuilder(charSequence.length() - (i2 - i));
            sb.append(charSequence, 0, i);
            sb.append(charSequence, i2, charSequence.length());
            return sb;
        }
        throw new IndexOutOfBoundsException("End index (" + i2 + ") is less than start index (" + i + ").");
    }

    @kotlin.internal.f
    private static final String p(@cka String str, int i, int i2) {
        if (str != null) {
            return p.a(str, i, i2).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final CharSequence c(@cka CharSequence charSequence, @cka cbx cbxVar) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cbxVar, "range");
        return p.a(charSequence, cbxVar.aPw().intValue(), cbxVar.aPy().intValue() + 1);
    }

    @kotlin.internal.f
    private static final String c(@cka String str, cbx cbxVar) {
        if (str != null) {
            return p.c((CharSequence) str, cbxVar).toString();
        }
        throw new an("null cannot be cast to non-null type kotlin.CharSequence");
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "prefix");
        if (p.a(charSequence, charSequence2, false, 2, (Object) null)) {
            return charSequence.subSequence(charSequence2.length(), charSequence.length());
        }
        return charSequence.subSequence(0, charSequence.length());
    }

    @cka
    public static final String f(@cka String str, @cka CharSequence charSequence) {
        bzs.j(str, "$receiver");
        bzs.j(charSequence, "prefix");
        if (!p.a((CharSequence) str, charSequence, false, 2, (Object) null)) {
            return str;
        }
        String substring = str.substring(charSequence.length());
        bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
        return substring;
    }

    @cka
    public static final CharSequence b(@cka CharSequence charSequence, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "suffix");
        if (p.b(charSequence, charSequence2, false, 2, (Object) null)) {
            return charSequence.subSequence(0, charSequence.length() - charSequence2.length());
        }
        return charSequence.subSequence(0, charSequence.length());
    }

    @cka
    public static final String g(@cka String str, @cka CharSequence charSequence) {
        bzs.j(str, "$receiver");
        bzs.j(charSequence, "suffix");
        if (!p.b((CharSequence) str, charSequence, false, 2, (Object) null)) {
            return str;
        }
        String substring = str.substring(0, str.length() - charSequence.length());
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static final CharSequence b(@cka CharSequence charSequence, @cka CharSequence charSequence2, @cka CharSequence charSequence3) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "prefix");
        bzs.j(charSequence3, "suffix");
        if (charSequence.length() >= charSequence2.length() + charSequence3.length() && p.a(charSequence, charSequence2, false, 2, (Object) null) && p.b(charSequence, charSequence3, false, 2, (Object) null)) {
            return charSequence.subSequence(charSequence2.length(), charSequence.length() - charSequence3.length());
        }
        return charSequence.subSequence(0, charSequence.length());
    }

    @cka
    public static final String a(@cka String str, @cka CharSequence charSequence, @cka CharSequence charSequence2) {
        bzs.j(str, "$receiver");
        bzs.j(charSequence, "prefix");
        bzs.j(charSequence2, "suffix");
        if (str.length() >= charSequence.length() + charSequence2.length()) {
            String str2 = str;
            if (p.a((CharSequence) str2, charSequence, false, 2, (Object) null) && p.b((CharSequence) str2, charSequence2, false, 2, (Object) null)) {
                String substring = str.substring(charSequence.length(), str.length() - charSequence2.length());
                bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                return substring;
            }
        }
        return str;
    }

    @cka
    public static final CharSequence c(@cka CharSequence charSequence, @cka CharSequence charSequence2) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, RequestParameters.DELIMITER);
        return p.b(charSequence, charSequence2, charSequence2);
    }

    @cka
    public static final String h(@cka String str, @cka CharSequence charSequence) {
        bzs.j(str, "$receiver");
        bzs.j(charSequence, RequestParameters.DELIMITER);
        return p.a(str, charSequence, charSequence);
    }

    @cka
    public static /* synthetic */ String a(String str, char c2, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = str;
        }
        return p.a(str, c2, str2, str3);
    }

    @cka
    public static final String a(@cka String str, char c2, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "replacement");
        bzs.j(str3, "missingDelimiterValue");
        String str4 = str;
        int a2 = p.a((CharSequence) str4, c2, 0, false, 6, (Object) null);
        return a2 == -1 ? str3 : p.a((CharSequence) str4, 0, a2, (CharSequence) str2).toString();
    }

    @cka
    public static /* synthetic */ String a(String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 4) != 0) {
            str4 = str;
        }
        return p.d(str, str2, str3, str4);
    }

    @cka
    public static final String d(@cka String str, @cka String str2, @cka String str3, @cka String str4) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "replacement");
        bzs.j(str4, "missingDelimiterValue");
        String str5 = str;
        int a2 = p.a((CharSequence) str5, str2, 0, false, 6, (Object) null);
        return a2 == -1 ? str4 : p.a((CharSequence) str5, 0, a2, (CharSequence) str3).toString();
    }

    @cka
    public static /* synthetic */ String b(String str, char c2, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = str;
        }
        return p.b(str, c2, str2, str3);
    }

    @cka
    public static final String b(@cka String str, char c2, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "replacement");
        bzs.j(str3, "missingDelimiterValue");
        String str4 = str;
        int a2 = p.a((CharSequence) str4, c2, 0, false, 6, (Object) null);
        return a2 == -1 ? str3 : p.a((CharSequence) str4, a2 + 1, str.length(), (CharSequence) str2).toString();
    }

    @cka
    public static /* synthetic */ String b(String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 4) != 0) {
            str4 = str;
        }
        return p.e(str, str2, str3, str4);
    }

    @cka
    public static final String e(@cka String str, @cka String str2, @cka String str3, @cka String str4) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "replacement");
        bzs.j(str4, "missingDelimiterValue");
        String str5 = str;
        int a2 = p.a((CharSequence) str5, str2, 0, false, 6, (Object) null);
        return a2 == -1 ? str4 : p.a((CharSequence) str5, a2 + str2.length(), str.length(), (CharSequence) str3).toString();
    }

    @cka
    public static /* synthetic */ String c(String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 4) != 0) {
            str4 = str;
        }
        return p.f(str, str2, str3, str4);
    }

    @cka
    public static final String f(@cka String str, @cka String str2, @cka String str3, @cka String str4) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "replacement");
        bzs.j(str4, "missingDelimiterValue");
        String str5 = str;
        int b2 = p.b((CharSequence) str5, str2, 0, false, 6, (Object) null);
        return b2 == -1 ? str4 : p.a((CharSequence) str5, b2 + str2.length(), str.length(), (CharSequence) str3).toString();
    }

    @cka
    public static /* synthetic */ String c(String str, char c2, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = str;
        }
        return p.c(str, c2, str2, str3);
    }

    @cka
    public static final String c(@cka String str, char c2, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "replacement");
        bzs.j(str3, "missingDelimiterValue");
        String str4 = str;
        int b2 = p.b((CharSequence) str4, c2, 0, false, 6, (Object) null);
        return b2 == -1 ? str3 : p.a((CharSequence) str4, b2 + 1, str.length(), (CharSequence) str2).toString();
    }

    @cka
    public static /* synthetic */ String d(String str, char c2, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str3 = str;
        }
        return p.d(str, c2, str2, str3);
    }

    @cka
    public static final String d(@cka String str, char c2, @cka String str2, @cka String str3) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "replacement");
        bzs.j(str3, "missingDelimiterValue");
        String str4 = str;
        int b2 = p.b((CharSequence) str4, c2, 0, false, 6, (Object) null);
        return b2 == -1 ? str3 : p.a((CharSequence) str4, 0, b2, (CharSequence) str2).toString();
    }

    @cka
    public static /* synthetic */ String d(String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 4) != 0) {
            str4 = str;
        }
        return p.g(str, str2, str3, str4);
    }

    @cka
    public static final String g(@cka String str, @cka String str2, @cka String str3, @cka String str4) {
        bzs.j(str, "$receiver");
        bzs.j(str2, RequestParameters.DELIMITER);
        bzs.j(str3, "replacement");
        bzs.j(str4, "missingDelimiterValue");
        String str5 = str;
        int b2 = p.b((CharSequence) str5, str2, 0, false, 6, (Object) null);
        return b2 == -1 ? str4 : p.a((CharSequence) str5, 0, b2, (CharSequence) str3).toString();
    }

    @kotlin.internal.f
    private static final String a(@cka CharSequence charSequence, m mVar, String str) {
        return mVar.replace(charSequence, str);
    }

    @kotlin.internal.f
    private static final String a(@cka CharSequence charSequence, m mVar, bxp<? super k, ? extends CharSequence> bxpVar) {
        return mVar.replace(charSequence, bxpVar);
    }

    @kotlin.internal.f
    private static final String b(@cka CharSequence charSequence, m mVar, String str) {
        return mVar.replaceFirst(charSequence, str);
    }

    @kotlin.internal.f
    private static final boolean a(@cka CharSequence charSequence, m mVar) {
        return mVar.matches(charSequence);
    }

    public static final boolean b(@cka CharSequence charSequence, int i, @cka CharSequence charSequence2, int i2, int i3, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        if (i2 < 0 || i < 0 || i > charSequence.length() - i3 || i2 > charSequence2.length() - i3) {
            return false;
        }
        for (int i4 = 0; i4 < i3; i4++) {
            if (!kotlin.text.a.a(charSequence.charAt(i + i4), charSequence2.charAt(i2 + i4), z)) {
                return false;
            }
        }
        return true;
    }

    public static /* synthetic */ boolean a(CharSequence charSequence, char c2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.a(charSequence, c2, z);
    }

    public static final boolean a(@cka CharSequence charSequence, char c2, boolean z) {
        bzs.j(charSequence, "$receiver");
        return charSequence.length() > 0 && kotlin.text.a.a(charSequence.charAt(0), c2, z);
    }

    public static /* synthetic */ boolean b(CharSequence charSequence, char c2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.b(charSequence, c2, z);
    }

    public static final boolean b(@cka CharSequence charSequence, char c2, boolean z) {
        bzs.j(charSequence, "$receiver");
        return charSequence.length() > 0 && kotlin.text.a.a(charSequence.charAt(p.E(charSequence)), c2, z);
    }

    public static /* synthetic */ boolean a(CharSequence charSequence, CharSequence charSequence2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.a(charSequence, charSequence2, z);
    }

    public static final boolean a(@cka CharSequence charSequence, @cka CharSequence charSequence2, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "prefix");
        if (!z && (charSequence instanceof String) && (charSequence2 instanceof String)) {
            return p.b((String) charSequence, (String) charSequence2, false, 2, (Object) null);
        }
        return p.b(charSequence, 0, charSequence2, 0, charSequence2.length(), z);
    }

    public static /* synthetic */ boolean a(CharSequence charSequence, CharSequence charSequence2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, charSequence2, i, z);
    }

    public static final boolean a(@cka CharSequence charSequence, @cka CharSequence charSequence2, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "prefix");
        if (!z && (charSequence instanceof String) && (charSequence2 instanceof String)) {
            return p.a((String) charSequence, (String) charSequence2, i, false, 4, (Object) null);
        }
        return p.b(charSequence, i, charSequence2, 0, charSequence2.length(), z);
    }

    public static /* synthetic */ boolean b(CharSequence charSequence, CharSequence charSequence2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.b(charSequence, charSequence2, z);
    }

    public static final boolean b(@cka CharSequence charSequence, @cka CharSequence charSequence2, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "suffix");
        if (!z && (charSequence instanceof String) && (charSequence2 instanceof String)) {
            return p.c((String) charSequence, (String) charSequence2, false, 2, (Object) null);
        }
        return p.b(charSequence, charSequence.length() - charSequence2.length(), charSequence2, 0, charSequence2.length(), z);
    }

    @cka
    public static /* synthetic */ String c(CharSequence charSequence, CharSequence charSequence2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.c(charSequence, charSequence2, z);
    }

    @cka
    public static final String c(@cka CharSequence charSequence, @cka CharSequence charSequence2, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        int min = Math.min(charSequence.length(), charSequence2.length());
        int i = 0;
        while (i < min && kotlin.text.a.a(charSequence.charAt(i), charSequence2.charAt(i), z)) {
            i++;
        }
        int i2 = i - 1;
        if (p.c(charSequence, i2) || p.c(charSequence2, i2)) {
            i--;
        }
        return charSequence.subSequence(0, i).toString();
    }

    @cka
    public static /* synthetic */ String d(CharSequence charSequence, CharSequence charSequence2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.d(charSequence, charSequence2, z);
    }

    @cka
    public static final String d(@cka CharSequence charSequence, @cka CharSequence charSequence2, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        int length = charSequence.length();
        int min = Math.min(length, charSequence2.length());
        int i = 0;
        while (i < min && kotlin.text.a.a(charSequence.charAt((length - i) - 1), charSequence2.charAt((r1 - i) - 1), z)) {
            i++;
        }
        if (p.c(charSequence, (length - i) - 1) || p.c(charSequence2, (r1 - i) - 1)) {
            i--;
        }
        return charSequence.subSequence(length - i, length).toString();
    }

    public static /* synthetic */ int a(CharSequence charSequence, char[] cArr, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, cArr, i, z);
    }

    public static final int a(@cka CharSequence charSequence, @cka char[] cArr, int i, boolean z) {
        boolean z2;
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "chars");
        if (!z && cArr.length == 1 && (charSequence instanceof String)) {
            return ((String) charSequence).indexOf(kotlin.collections.l.k(cArr), i);
        }
        int cB = ccb.cB(i, 0);
        int E = p.E(charSequence);
        if (cB > E) {
            return -1;
        }
        while (true) {
            char charAt = charSequence.charAt(cB);
            int length = cArr.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    z2 = false;
                    break;
                }
                if (kotlin.text.a.a(cArr[i2], charAt, z)) {
                    z2 = true;
                    break;
                }
                i2++;
            }
            if (z2) {
                return cB;
            }
            if (cB == E) {
                return -1;
            }
            cB++;
        }
    }

    public static /* synthetic */ int b(CharSequence charSequence, char[] cArr, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = p.E(charSequence);
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, cArr, i, z);
    }

    public static final int b(@cka CharSequence charSequence, @cka char[] cArr, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "chars");
        if (!z && cArr.length == 1 && (charSequence instanceof String)) {
            return ((String) charSequence).lastIndexOf(kotlin.collections.l.k(cArr), i);
        }
        for (int cC = ccb.cC(i, p.E(charSequence)); cC >= 0; cC--) {
            char charAt = charSequence.charAt(cC);
            int length = cArr.length;
            boolean z2 = false;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    break;
                }
                if (kotlin.text.a.a(cArr[i2], charAt, z)) {
                    z2 = true;
                    break;
                }
                i2++;
            }
            if (z2) {
                return cC;
            }
        }
        return -1;
    }

    static /* synthetic */ int a(CharSequence charSequence, CharSequence charSequence2, int i, int i2, boolean z, boolean z2, int i3, Object obj) {
        return a(charSequence, charSequence2, i, i2, z, (i3 & 16) != 0 ? false : z2);
    }

    private static final int a(@cka CharSequence charSequence, CharSequence charSequence2, int i, int i2, boolean z, boolean z2) {
        cbx cz;
        if (!z2) {
            cz = new cbx(ccb.cB(i, 0), ccb.cC(i2, charSequence.length()));
        } else {
            cz = ccb.cz(ccb.cC(i, p.E(charSequence)), ccb.cB(i2, 0));
        }
        if ((charSequence instanceof String) && (charSequence2 instanceof String)) {
            int first = cz.getFirst();
            int last = cz.getLast();
            int aPt = cz.aPt();
            if (aPt > 0) {
                if (first > last) {
                    return -1;
                }
            } else if (first < last) {
                return -1;
            }
            while (!p.a((String) charSequence2, 0, (String) charSequence, first, charSequence2.length(), z)) {
                if (first == last) {
                    return -1;
                }
                first += aPt;
            }
            return first;
        }
        int first2 = cz.getFirst();
        int last2 = cz.getLast();
        int aPt2 = cz.aPt();
        if (aPt2 > 0) {
            if (first2 > last2) {
                return -1;
            }
        } else if (first2 < last2) {
            return -1;
        }
        while (!p.b(charSequence2, 0, charSequence, first2, charSequence2.length(), z)) {
            if (first2 == last2) {
                return -1;
            }
            first2 += aPt2;
        }
        return first2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final kotlin.v<Integer, String> a(@cka CharSequence charSequence, Collection<String> collection, int i, boolean z, boolean z2) {
        Object obj;
        Object obj2;
        if (!z && collection.size() == 1) {
            String str = (String) kotlin.collections.t.V(collection);
            int a2 = !z2 ? p.a(charSequence, str, i, false, 4, (Object) null) : p.b(charSequence, str, i, false, 4, (Object) null);
            if (a2 < 0) {
                return null;
            }
            return al.m(Integer.valueOf(a2), str);
        }
        cbx cbxVar = !z2 ? new cbx(ccb.cB(i, 0), charSequence.length()) : ccb.cz(ccb.cC(i, p.E(charSequence)), 0);
        if (charSequence instanceof String) {
            int first = cbxVar.getFirst();
            int last = cbxVar.getLast();
            int aPt = cbxVar.aPt();
            if (aPt <= 0 ? first >= last : first <= last) {
                while (true) {
                    Iterator<T> it = collection.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            obj2 = null;
                            break;
                        }
                        obj2 = it.next();
                        String str2 = (String) obj2;
                        if (p.a(str2, 0, (String) charSequence, first, str2.length(), z)) {
                            break;
                        }
                    }
                    String str3 = (String) obj2;
                    if (str3 == null) {
                        if (first == last) {
                            break;
                        }
                        first += aPt;
                    } else {
                        return al.m(Integer.valueOf(first), str3);
                    }
                }
            }
        } else {
            int first2 = cbxVar.getFirst();
            int last2 = cbxVar.getLast();
            int aPt2 = cbxVar.aPt();
            if (aPt2 <= 0 ? first2 >= last2 : first2 <= last2) {
                while (true) {
                    Iterator<T> it2 = collection.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            obj = null;
                            break;
                        }
                        obj = it2.next();
                        String str4 = (String) obj;
                        if (p.b(str4, 0, charSequence, first2, str4.length(), z)) {
                            break;
                        }
                    }
                    String str5 = (String) obj;
                    if (str5 == null) {
                        if (first2 == last2) {
                            break;
                        }
                        first2 += aPt2;
                    } else {
                        return al.m(Integer.valueOf(first2), str5);
                    }
                }
            }
        }
        return null;
    }

    @ckb
    public static /* synthetic */ kotlin.v a(CharSequence charSequence, Collection collection, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, (Collection<String>) collection, i, z);
    }

    @ckb
    public static final kotlin.v<Integer, String> a(@cka CharSequence charSequence, @cka Collection<String> collection, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(collection, "strings");
        return a(charSequence, collection, i, z, false);
    }

    @ckb
    public static /* synthetic */ kotlin.v b(CharSequence charSequence, Collection collection, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = p.E(charSequence);
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, (Collection<String>) collection, i, z);
    }

    @ckb
    public static final kotlin.v<Integer, String> b(@cka CharSequence charSequence, @cka Collection<String> collection, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(collection, "strings");
        return a(charSequence, collection, i, z, true);
    }

    public static /* synthetic */ int c(CharSequence charSequence, Collection collection, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.c(charSequence, (Collection<String>) collection, i, z);
    }

    public static final int c(@cka CharSequence charSequence, @cka Collection<String> collection, int i, boolean z) {
        Integer first;
        bzs.j(charSequence, "$receiver");
        bzs.j(collection, "strings");
        kotlin.v<Integer, String> a2 = a(charSequence, collection, i, z, false);
        if (a2 == null || (first = a2.getFirst()) == null) {
            return -1;
        }
        return first.intValue();
    }

    public static /* synthetic */ int d(CharSequence charSequence, Collection collection, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = p.E(charSequence);
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.d(charSequence, (Collection<String>) collection, i, z);
    }

    public static final int d(@cka CharSequence charSequence, @cka Collection<String> collection, int i, boolean z) {
        Integer first;
        bzs.j(charSequence, "$receiver");
        bzs.j(collection, "strings");
        kotlin.v<Integer, String> a2 = a(charSequence, collection, i, z, true);
        if (a2 == null || (first = a2.getFirst()) == null) {
            return -1;
        }
        return first.intValue();
    }

    public static /* synthetic */ int a(CharSequence charSequence, char c2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, c2, i, z);
    }

    public static final int a(@cka CharSequence charSequence, char c2, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        return (z || !(charSequence instanceof String)) ? p.a(charSequence, new char[]{c2}, i, z) : ((String) charSequence).indexOf(c2, i);
    }

    public static /* synthetic */ int a(CharSequence charSequence, String str, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(charSequence, str, i, z);
    }

    public static final int a(@cka CharSequence charSequence, @cka String str, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(str, "string");
        if (z || !(charSequence instanceof String)) {
            return a(charSequence, (CharSequence) str, i, charSequence.length(), z, false, 16, (Object) null);
        }
        return ((String) charSequence).indexOf(str, i);
    }

    public static /* synthetic */ int b(CharSequence charSequence, char c2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = p.E(charSequence);
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, c2, i, z);
    }

    public static final int b(@cka CharSequence charSequence, char c2, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        return (z || !(charSequence instanceof String)) ? p.b(charSequence, new char[]{c2}, i, z) : ((String) charSequence).lastIndexOf(c2, i);
    }

    public static /* synthetic */ int b(CharSequence charSequence, String str, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = p.E(charSequence);
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.b(charSequence, str, i, z);
    }

    public static final int b(@cka CharSequence charSequence, @cka String str, int i, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(str, "string");
        if (z || !(charSequence instanceof String)) {
            return a(charSequence, (CharSequence) str, i, 0, z, true);
        }
        return ((String) charSequence).lastIndexOf(str, i);
    }

    public static /* synthetic */ boolean e(CharSequence charSequence, CharSequence charSequence2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.e(charSequence, charSequence2, z);
    }

    public static final boolean e(@cka CharSequence charSequence, @cka CharSequence charSequence2, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        if (charSequence2 instanceof String) {
            if (p.a(charSequence, (String) charSequence2, 0, z, 2, (Object) null) < 0) {
                return false;
            }
        } else if (a(charSequence, charSequence2, 0, charSequence.length(), z, false, 16, (Object) null) < 0) {
            return false;
        }
        return true;
    }

    public static /* synthetic */ boolean c(CharSequence charSequence, char c2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.c(charSequence, c2, z);
    }

    public static final boolean c(@cka CharSequence charSequence, char c2, boolean z) {
        bzs.j(charSequence, "$receiver");
        return p.a(charSequence, c2, 0, z, 2, (Object) null) >= 0;
    }

    @kotlin.internal.f
    private static final boolean b(@cka CharSequence charSequence, m mVar) {
        bzs.j(charSequence, "$receiver");
        return mVar.containsMatchIn(charSequence);
    }

    static /* synthetic */ ccq a(CharSequence charSequence, char[] cArr, int i, boolean z, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i = 0;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        if ((i3 & 8) != 0) {
            i2 = 0;
        }
        return a(charSequence, cArr, i, z, i2);
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\r\n\u0002\b\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0002H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "Lkotlin/Pair;", "", "", "startIndex", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class b extends bzt implements bya<CharSequence, Integer, kotlin.v<? extends Integer, ? extends Integer>> {
        final /* synthetic */ char[] $delimiters;
        final /* synthetic */ boolean $ignoreCase;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(char[] cArr, boolean z) {
            super(2);
            this.$delimiters = cArr;
            this.$ignoreCase = z;
        }

        @Override // def.bya
        public /* synthetic */ kotlin.v<? extends Integer, ? extends Integer> invoke(CharSequence charSequence, Integer num) {
            return invoke(charSequence, num.intValue());
        }

        @ckb
        public final kotlin.v<Integer, Integer> invoke(@cka CharSequence charSequence, int i) {
            bzs.j(charSequence, "$receiver");
            int a = p.a(charSequence, this.$delimiters, i, this.$ignoreCase);
            if (a < 0) {
                return null;
            }
            return al.m(Integer.valueOf(a), 1);
        }
    }

    private static final ccq<cbx> a(@cka CharSequence charSequence, char[] cArr, int i, boolean z, int i2) {
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException(("Limit must be non-negative, but was " + i2 + '.').toString());
        }
        return new f(charSequence, i, i2, new b(cArr, z));
    }

    static /* synthetic */ ccq a(CharSequence charSequence, String[] strArr, int i, boolean z, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i = 0;
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        if ((i3 & 8) != 0) {
            i2 = 0;
        }
        return a(charSequence, strArr, i, z, i2);
    }

    private static final ccq<cbx> a(@cka CharSequence charSequence, String[] strArr, int i, boolean z, int i2) {
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException(("Limit must be non-negative, but was " + i2 + '.').toString());
        }
        return new f(charSequence, i, i2, new c(kotlin.collections.l.asList(strArr), z));
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\r\n\u0002\b\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0002H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "Lkotlin/Pair;", "", "", "startIndex", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class c extends bzt implements bya<CharSequence, Integer, kotlin.v<? extends Integer, ? extends Integer>> {
        final /* synthetic */ List $delimitersList;
        final /* synthetic */ boolean $ignoreCase;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        c(List list, boolean z) {
            super(2);
            this.$delimitersList = list;
            this.$ignoreCase = z;
        }

        @Override // def.bya
        public /* synthetic */ kotlin.v<? extends Integer, ? extends Integer> invoke(CharSequence charSequence, Integer num) {
            return invoke(charSequence, num.intValue());
        }

        @ckb
        public final kotlin.v<Integer, Integer> invoke(@cka CharSequence charSequence, int i) {
            bzs.j(charSequence, "$receiver");
            kotlin.v a = w.a(charSequence, (Collection<String>) this.$delimitersList, i, this.$ignoreCase, false);
            if (a != null) {
                return al.m(a.getFirst(), Integer.valueOf(((String) a.getSecond()).length()));
            }
            return null;
        }
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "Lkotlin/ranges/IntRange;", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class d extends bzt implements bxp<cbx, String> {
        final /* synthetic */ CharSequence receiver$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        d(CharSequence charSequence) {
            super(1);
            this.receiver$0 = charSequence;
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka cbx cbxVar) {
            bzs.j(cbxVar, "it");
            return p.b(this.receiver$0, cbxVar);
        }
    }

    @cka
    public static /* synthetic */ ccq a(CharSequence charSequence, String[] strArr, boolean z, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        if ((i2 & 4) != 0) {
            i = 0;
        }
        return p.a(charSequence, strArr, z, i);
    }

    @cka
    public static final ccq<String> a(@cka CharSequence charSequence, @cka String[] strArr, boolean z, int i) {
        bzs.j(charSequence, "$receiver");
        bzs.j(strArr, "delimiters");
        return ccr.w(a(charSequence, strArr, 0, z, i, 2, (Object) null), new d(charSequence));
    }

    @cka
    public static /* synthetic */ List b(CharSequence charSequence, String[] strArr, boolean z, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        if ((i2 & 4) != 0) {
            i = 0;
        }
        return p.b(charSequence, strArr, z, i);
    }

    @cka
    public static final List<String> b(@cka CharSequence charSequence, @cka String[] strArr, boolean z, int i) {
        bzs.j(charSequence, "$receiver");
        bzs.j(strArr, "delimiters");
        if (strArr.length == 1) {
            String str = strArr[0];
            if (!(str.length() == 0)) {
                return a(charSequence, str, z, i);
            }
        }
        Iterable I = ccr.I(a(charSequence, strArr, 0, z, i, 2, (Object) null));
        ArrayList arrayList = new ArrayList(kotlin.collections.t.a(I, 10));
        Iterator it = I.iterator();
        while (it.hasNext()) {
            arrayList.add(p.b(charSequence, (cbx) it.next()));
        }
        return arrayList;
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "Lkotlin/ranges/IntRange;", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class e extends bzt implements bxp<cbx, String> {
        final /* synthetic */ CharSequence receiver$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        e(CharSequence charSequence) {
            super(1);
            this.receiver$0 = charSequence;
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka cbx cbxVar) {
            bzs.j(cbxVar, "it");
            return p.b(this.receiver$0, cbxVar);
        }
    }

    @cka
    public static /* synthetic */ ccq a(CharSequence charSequence, char[] cArr, boolean z, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        if ((i2 & 4) != 0) {
            i = 0;
        }
        return p.a(charSequence, cArr, z, i);
    }

    @cka
    public static final ccq<String> a(@cka CharSequence charSequence, @cka char[] cArr, boolean z, int i) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "delimiters");
        return ccr.w(a(charSequence, cArr, 0, z, i, 2, (Object) null), new e(charSequence));
    }

    @cka
    public static /* synthetic */ List b(CharSequence charSequence, char[] cArr, boolean z, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        if ((i2 & 4) != 0) {
            i = 0;
        }
        return p.b(charSequence, cArr, z, i);
    }

    @cka
    public static final List<String> b(@cka CharSequence charSequence, @cka char[] cArr, boolean z, int i) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "delimiters");
        if (cArr.length == 1) {
            return a(charSequence, String.valueOf(cArr[0]), z, i);
        }
        Iterable I = ccr.I(a(charSequence, cArr, 0, z, i, 2, (Object) null));
        ArrayList arrayList = new ArrayList(kotlin.collections.t.a(I, 10));
        Iterator it = I.iterator();
        while (it.hasNext()) {
            arrayList.add(p.b(charSequence, (cbx) it.next()));
        }
        return arrayList;
    }

    private static final List<String> a(@cka CharSequence charSequence, String str, boolean z, int i) {
        int i2 = 0;
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Limit must be non-negative, but was " + i + '.').toString());
        }
        int a2 = p.a(charSequence, str, 0, z);
        if (a2 == -1 || i == 1) {
            return kotlin.collections.t.cU(charSequence.toString());
        }
        boolean z2 = i > 0;
        ArrayList arrayList = new ArrayList(z2 ? ccb.cC(i, 10) : 10);
        do {
            arrayList.add(charSequence.subSequence(i2, a2).toString());
            i2 = str.length() + a2;
            if (z2 && arrayList.size() == i - 1) {
                break;
            }
            a2 = p.a(charSequence, str, i2, z);
        } while (a2 != -1);
        arrayList.add(charSequence.subSequence(i2, charSequence.length()).toString());
        return arrayList;
    }

    @kotlin.internal.f
    private static final List<String> a(@cka CharSequence charSequence, m mVar, int i) {
        return mVar.split(charSequence, i);
    }

    @cka
    public static final ccq<String> F(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return p.a(charSequence, new String[]{"\r\n", "\n", "\r"}, false, 0, 6, (Object) null);
    }

    @cka
    public static final List<String> G(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        return ccr.q(p.F(charSequence));
    }

    @cka
    public static final CharSequence a(@cka CharSequence charSequence, @cka char... cArr) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "chars");
        int length = charSequence.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            boolean a2 = kotlin.collections.l.a(cArr, charSequence.charAt(!z ? i : length));
            if (z) {
                if (!a2) {
                    break;
                }
                length--;
            } else if (a2) {
                i++;
            } else {
                z = true;
            }
        }
        return charSequence.subSequence(i, length + 1);
    }

    @cka
    public static final String b(@cka String str, @cka char... cArr) {
        bzs.j(str, "$receiver");
        bzs.j(cArr, "chars");
        String str2 = str;
        int length = str2.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            boolean a2 = kotlin.collections.l.a(cArr, str2.charAt(!z ? i : length));
            if (z) {
                if (!a2) {
                    break;
                }
                length--;
            } else if (a2) {
                i++;
            } else {
                z = true;
            }
        }
        return str2.subSequence(i, length + 1).toString();
    }

    @cka
    public static final CharSequence b(@cka CharSequence charSequence, @cka char... cArr) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "chars");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            if (!kotlin.collections.l.a(cArr, charSequence.charAt(i))) {
                return charSequence.subSequence(i, charSequence.length());
            }
        }
        return "";
    }

    @cka
    public static final String c(@cka String str, @cka char... cArr) {
        String str2;
        bzs.j(str, "$receiver");
        bzs.j(cArr, "chars");
        String str3 = str;
        int length = str3.length();
        int i = 0;
        while (true) {
            if (i < length) {
                if (!kotlin.collections.l.a(cArr, str3.charAt(i))) {
                    str2 = str3.subSequence(i, str3.length());
                    break;
                }
                i++;
            } else {
                break;
            }
        }
        return str2.toString();
    }

    @cka
    public static final CharSequence c(@cka CharSequence charSequence, @cka char... cArr) {
        bzs.j(charSequence, "$receiver");
        bzs.j(cArr, "chars");
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                return "";
            }
        } while (kotlin.collections.l.a(cArr, charSequence.charAt(length)));
        return charSequence.subSequence(0, length + 1).toString();
    }

    @cka
    public static final String d(@cka String str, @cka char... cArr) {
        String str2;
        bzs.j(str, "$receiver");
        bzs.j(cArr, "chars");
        String str3 = str;
        int length = str3.length();
        while (true) {
            length--;
            if (length >= 0) {
                if (!kotlin.collections.l.a(cArr, str3.charAt(length))) {
                    str2 = str3.subSequence(0, length + 1).toString();
                    break;
                }
            } else {
                break;
            }
        }
        return str2.toString();
    }

    @cka
    public static final CharSequence trim(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int length = charSequence.length() - 1;
        int i = 0;
        boolean z = false;
        while (i <= length) {
            boolean isWhitespace = kotlin.text.a.isWhitespace(charSequence.charAt(!z ? i : length));
            if (z) {
                if (!isWhitespace) {
                    break;
                }
                length--;
            } else if (isWhitespace) {
                i++;
            } else {
                z = true;
            }
        }
        return charSequence.subSequence(i, length + 1);
    }

    @cka
    public static final CharSequence w(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            if (!kotlin.text.a.isWhitespace(charSequence.charAt(i))) {
                return charSequence.subSequence(i, charSequence.length());
            }
        }
        return "";
    }

    @cka
    public static final CharSequence x(@cka CharSequence charSequence) {
        bzs.j(charSequence, "$receiver");
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                return "";
            }
        } while (kotlin.text.a.isWhitespace(charSequence.charAt(length)));
        return charSequence.subSequence(0, length + 1).toString();
    }

    @kotlin.internal.f
    static /* synthetic */ List a(CharSequence charSequence, m mVar, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return mVar.split(charSequence, i);
    }
}
