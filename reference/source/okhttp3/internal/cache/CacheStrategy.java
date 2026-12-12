package okhttp3.internal.cache;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.tencent.bugly.beta.tinker.TinkerReport;
import java.util.Date;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.d;
import okhttp3.internal.Internal;
import okhttp3.internal.http.HttpDate;
import okhttp3.u;

/* loaded from: classes.dex */
public final class CacheStrategy {

    @Nullable
    public final ad cacheResponse;

    @Nullable
    public final ab networkRequest;

    CacheStrategy(ab abVar, ad adVar) {
        this.networkRequest = abVar;
        this.cacheResponse = adVar;
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x002e, code lost:
    
        if (r3.aTG().isPrivate() == false) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean isCacheable(ad adVar, ab abVar) {
        switch (adVar.code()) {
            case 200:
            case TinkerReport.KEY_APPLIED_SUCC_COST_60S_LESS /* 203 */:
            case TinkerReport.KEY_APPLIED_SUCC_COST_OTHER /* 204 */:
            case 300:
            case TinkerReport.KEY_LOADED_MISMATCH_LIB /* 301 */:
            case 308:
            case TinkerReport.KEY_LOADED_SUCC_COST_OTHER /* 404 */:
            case 405:
            case 410:
            case 414:
            case 501:
                break;
            case TinkerReport.KEY_LOADED_MISMATCH_RESOURCE /* 302 */:
            case 307:
                if (adVar.oO("Expires") == null) {
                    if (adVar.aTG().aRy() == -1) {
                        if (!adVar.aTG().aRA()) {
                            break;
                        }
                    }
                }
                break;
            default:
                return false;
        }
        return (adVar.aTG().aRx() || abVar.aTG().aRx()) ? false : true;
    }

    /* loaded from: classes2.dex */
    public static class Factory {
        private int ageSeconds;
        final ad cacheResponse;
        private String etag;
        private Date expires;
        private Date lastModified;
        private String lastModifiedString;
        final long nowMillis;
        private long receivedResponseMillis;
        final ab request;
        private long sentRequestMillis;
        private Date servedDate;
        private String servedDateString;

        public Factory(long j, ab abVar, ad adVar) {
            this.ageSeconds = -1;
            this.nowMillis = j;
            this.request = abVar;
            this.cacheResponse = adVar;
            if (adVar != null) {
                this.sentRequestMillis = adVar.aTQ();
                this.receivedResponseMillis = adVar.aTR();
                u headers = adVar.headers();
                int size = headers.size();
                for (int i = 0; i < size; i++) {
                    String sh = headers.sh(i);
                    String sj = headers.sj(i);
                    if (HttpHeaders.DATE.equalsIgnoreCase(sh)) {
                        this.servedDate = HttpDate.parse(sj);
                        this.servedDateString = sj;
                    } else if ("Expires".equalsIgnoreCase(sh)) {
                        this.expires = HttpDate.parse(sj);
                    } else if (HttpHeaders.LAST_MODIFIED.equalsIgnoreCase(sh)) {
                        this.lastModified = HttpDate.parse(sj);
                        this.lastModifiedString = sj;
                    } else if (HttpHeaders.ETAG.equalsIgnoreCase(sh)) {
                        this.etag = sj;
                    } else if ("Age".equalsIgnoreCase(sh)) {
                        this.ageSeconds = okhttp3.internal.http.HttpHeaders.parseSeconds(sj, -1);
                    }
                }
            }
        }

        public CacheStrategy get() {
            CacheStrategy candidate = getCandidate();
            return (candidate.networkRequest == null || !this.request.aTG().aRE()) ? candidate : new CacheStrategy(null, null);
        }

        private CacheStrategy getCandidate() {
            String str;
            String str2;
            if (this.cacheResponse == null) {
                return new CacheStrategy(this.request, null);
            }
            if (this.request.aRv() && this.cacheResponse.handshake() == null) {
                return new CacheStrategy(this.request, null);
            }
            if (!CacheStrategy.isCacheable(this.cacheResponse, this.request)) {
                return new CacheStrategy(this.request, null);
            }
            d aTG = this.request.aTG();
            if (aTG.aRw() || hasConditions(this.request)) {
                return new CacheStrategy(this.request, null);
            }
            d aTG2 = this.cacheResponse.aTG();
            if (aTG2.immutable()) {
                return new CacheStrategy(null, this.cacheResponse);
            }
            long cacheResponseAge = cacheResponseAge();
            long computeFreshnessLifetime = computeFreshnessLifetime();
            if (aTG.aRy() != -1) {
                computeFreshnessLifetime = Math.min(computeFreshnessLifetime, TimeUnit.SECONDS.toMillis(aTG.aRy()));
            }
            long j = 0;
            long millis = aTG.aRD() != -1 ? TimeUnit.SECONDS.toMillis(aTG.aRD()) : 0L;
            if (!aTG2.aRB() && aTG.aRC() != -1) {
                j = TimeUnit.SECONDS.toMillis(aTG.aRC());
            }
            if (!aTG2.aRw()) {
                long j2 = millis + cacheResponseAge;
                if (j2 < j + computeFreshnessLifetime) {
                    ad.a aTL = this.cacheResponse.aTL();
                    if (j2 >= computeFreshnessLifetime) {
                        aTL.aT("Warning", "110 HttpURLConnection \"Response is stale\"");
                    }
                    if (cacheResponseAge > 86400000 && isFreshnessLifetimeHeuristic()) {
                        aTL.aT("Warning", "113 HttpURLConnection \"Heuristic expiration\"");
                    }
                    return new CacheStrategy(null, aTL.aTS());
                }
            }
            if (this.etag != null) {
                str = "If-None-Match";
                str2 = this.etag;
            } else if (this.lastModified != null) {
                str = "If-Modified-Since";
                str2 = this.lastModifiedString;
            } else if (this.servedDate != null) {
                str = "If-Modified-Since";
                str2 = this.servedDateString;
            } else {
                return new CacheStrategy(this.request, null);
            }
            u.a aSB = this.request.headers().aSB();
            Internal.instance.addLenient(aSB, str, str2);
            return new CacheStrategy(this.request.aTF().c(aSB.aSD()).build(), this.cacheResponse);
        }

        private long computeFreshnessLifetime() {
            long j;
            long j2;
            if (this.cacheResponse.aTG().aRy() != -1) {
                return TimeUnit.SECONDS.toMillis(r0.aRy());
            }
            if (this.expires != null) {
                if (this.servedDate != null) {
                    j2 = this.servedDate.getTime();
                } else {
                    j2 = this.receivedResponseMillis;
                }
                long time = this.expires.getTime() - j2;
                if (time > 0) {
                    return time;
                }
                return 0L;
            }
            if (this.lastModified == null || this.cacheResponse.request().aRf().aSR() != null) {
                return 0L;
            }
            if (this.servedDate != null) {
                j = this.servedDate.getTime();
            } else {
                j = this.sentRequestMillis;
            }
            long time2 = j - this.lastModified.getTime();
            if (time2 > 0) {
                return time2 / 10;
            }
            return 0L;
        }

        private long cacheResponseAge() {
            long max = this.servedDate != null ? Math.max(0L, this.receivedResponseMillis - this.servedDate.getTime()) : 0L;
            if (this.ageSeconds != -1) {
                max = Math.max(max, TimeUnit.SECONDS.toMillis(this.ageSeconds));
            }
            return max + (this.receivedResponseMillis - this.sentRequestMillis) + (this.nowMillis - this.receivedResponseMillis);
        }

        private boolean isFreshnessLifetimeHeuristic() {
            return this.cacheResponse.aTG().aRy() == -1 && this.expires == null;
        }

        private static boolean hasConditions(ab abVar) {
            return (abVar.oO("If-Modified-Since") == null && abVar.oO("If-None-Match") == null) ? false : true;
        }
    }
}
