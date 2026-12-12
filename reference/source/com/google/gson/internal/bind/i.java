package com.google.gson.internal.bind;

import com.google.gson.internal.bind.i;
import com.google.gson.k;
import com.google.gson.l;
import com.google.gson.m;
import com.google.gson.n;
import com.google.gson.q;
import com.google.gson.stream.JsonToken;
import com.google.gson.u;
import com.google.gson.v;
import com.google.gson.w;
import def.ckn;
import def.zt;
import def.zx;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.net.InetAddress;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Calendar;
import java.util.Currency;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.StringTokenizer;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicIntegerArray;

/* compiled from: TypeAdapters.java */
/* loaded from: classes.dex */
public final class i {
    public static final v<Class> aWR = new v<Class>() { // from class: com.google.gson.internal.bind.i.1
        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Class cls) throws IOException {
            throw new UnsupportedOperationException("Attempted to serialize java.lang.Class: " + cls.getName() + ". Forgot to register a type adapter?");
        }

        @Override // com.google.gson.v
        /* renamed from: n, reason: merged with bridge method [inline-methods] */
        public Class b(com.google.gson.stream.a aVar) throws IOException {
            throw new UnsupportedOperationException("Attempted to deserialize a java.lang.Class. Forgot to register a type adapter?");
        }
    }.HU();
    public static final w aWS = a(Class.class, aWR);
    public static final v<BitSet> aWT = new v<BitSet>() { // from class: com.google.gson.internal.bind.i.12
        /* JADX WARN: Code restructure failed: missing block: B:10:0x0040, code lost:
        
            r5 = false;
         */
        /* JADX WARN: Code restructure failed: missing block: B:22:0x0062, code lost:
        
            if (r7.nextInt() != 0) goto L19;
         */
        /* JADX WARN: Code restructure failed: missing block: B:9:0x003d, code lost:
        
            if (java.lang.Integer.parseInt(r1) != 0) goto L19;
         */
        @Override // com.google.gson.v
        /* renamed from: u, reason: merged with bridge method [inline-methods] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public BitSet b(com.google.gson.stream.a aVar) throws IOException {
            BitSet bitSet = new BitSet();
            aVar.beginArray();
            JsonToken Io = aVar.Io();
            int i = 0;
            while (Io != JsonToken.END_ARRAY) {
                boolean z = true;
                switch (AnonymousClass23.aWv[Io.ordinal()]) {
                    case 1:
                        break;
                    case 2:
                        z = aVar.nextBoolean();
                        if (z) {
                            bitSet.set(i);
                        }
                        i++;
                        Io = aVar.Io();
                    case 3:
                        String nextString = aVar.nextString();
                        try {
                            break;
                        } catch (NumberFormatException unused) {
                            throw new u("Error: Expecting: bitset number value (1, 0), Found: " + nextString);
                        }
                    default:
                        throw new u("Invalid bitset value type: " + Io);
                }
            }
            aVar.endArray();
            return bitSet;
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, BitSet bitSet) throws IOException {
            cVar.Iv();
            int length = bitSet.length();
            for (int i = 0; i < length; i++) {
                cVar.aR(bitSet.get(i) ? 1L : 0L);
            }
            cVar.Iw();
        }
    }.HU();
    public static final w aWU = a(BitSet.class, aWT);
    public static final v<Boolean> aWV = new v<Boolean>() { // from class: com.google.gson.internal.bind.i.22
        @Override // com.google.gson.v
        /* renamed from: F, reason: merged with bridge method [inline-methods] */
        public Boolean b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            if (aVar.Io() == JsonToken.STRING) {
                return Boolean.valueOf(Boolean.parseBoolean(aVar.nextString()));
            }
            return Boolean.valueOf(aVar.nextBoolean());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Boolean bool) throws IOException {
            cVar.b(bool);
        }
    };
    public static final v<Boolean> aWW = new v<Boolean>() { // from class: com.google.gson.internal.bind.i.24
        @Override // com.google.gson.v
        /* renamed from: F, reason: merged with bridge method [inline-methods] */
        public Boolean b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return Boolean.valueOf(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Boolean bool) throws IOException {
            cVar.cr(bool == null ? "null" : bool.toString());
        }
    };
    public static final w aWX = a(Boolean.TYPE, Boolean.class, aWV);
    public static final v<Number> aWY = new v<Number>() { // from class: com.google.gson.internal.bind.i.25
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return Byte.valueOf((byte) aVar.nextInt());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final w aWZ = a(Byte.TYPE, Byte.class, aWY);
    public static final v<Number> aXa = new v<Number>() { // from class: com.google.gson.internal.bind.i.26
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return Short.valueOf((short) aVar.nextInt());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final w aXb = a(Short.TYPE, Short.class, aXa);
    public static final v<Number> aXc = new v<Number>() { // from class: com.google.gson.internal.bind.i.27
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return Integer.valueOf(aVar.nextInt());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final w aXd = a(Integer.TYPE, Integer.class, aXc);
    public static final v<AtomicInteger> aXe = new v<AtomicInteger>() { // from class: com.google.gson.internal.bind.i.28
        @Override // com.google.gson.v
        /* renamed from: G, reason: merged with bridge method [inline-methods] */
        public AtomicInteger b(com.google.gson.stream.a aVar) throws IOException {
            try {
                return new AtomicInteger(aVar.nextInt());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, AtomicInteger atomicInteger) throws IOException {
            cVar.aR(atomicInteger.get());
        }
    }.HU();
    public static final w aXf = a(AtomicInteger.class, aXe);
    public static final v<AtomicBoolean> aXg = new v<AtomicBoolean>() { // from class: com.google.gson.internal.bind.i.29
        @Override // com.google.gson.v
        /* renamed from: H, reason: merged with bridge method [inline-methods] */
        public AtomicBoolean b(com.google.gson.stream.a aVar) throws IOException {
            return new AtomicBoolean(aVar.nextBoolean());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, AtomicBoolean atomicBoolean) throws IOException {
            cVar.bL(atomicBoolean.get());
        }
    }.HU();
    public static final w aXh = a(AtomicBoolean.class, aXg);
    public static final v<AtomicIntegerArray> aXi = new v<AtomicIntegerArray>() { // from class: com.google.gson.internal.bind.i.2
        @Override // com.google.gson.v
        /* renamed from: o, reason: merged with bridge method [inline-methods] */
        public AtomicIntegerArray b(com.google.gson.stream.a aVar) throws IOException {
            ArrayList arrayList = new ArrayList();
            aVar.beginArray();
            while (aVar.hasNext()) {
                try {
                    arrayList.add(Integer.valueOf(aVar.nextInt()));
                } catch (NumberFormatException e) {
                    throw new u(e);
                }
            }
            aVar.endArray();
            int size = arrayList.size();
            AtomicIntegerArray atomicIntegerArray = new AtomicIntegerArray(size);
            for (int i = 0; i < size; i++) {
                atomicIntegerArray.set(i, ((Integer) arrayList.get(i)).intValue());
            }
            return atomicIntegerArray;
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, AtomicIntegerArray atomicIntegerArray) throws IOException {
            cVar.Iv();
            int length = atomicIntegerArray.length();
            for (int i = 0; i < length; i++) {
                cVar.aR(atomicIntegerArray.get(i));
            }
            cVar.Iw();
        }
    }.HU();
    public static final w aXj = a(AtomicIntegerArray.class, aXi);
    public static final v<Number> aXk = new v<Number>() { // from class: com.google.gson.internal.bind.i.3
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return Long.valueOf(aVar.nextLong());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final v<Number> aXl = new v<Number>() { // from class: com.google.gson.internal.bind.i.4
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return Float.valueOf((float) aVar.nextDouble());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final v<Number> aXm = new v<Number>() { // from class: com.google.gson.internal.bind.i.5
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return Double.valueOf(aVar.nextDouble());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final v<Number> aXn = new v<Number>() { // from class: com.google.gson.internal.bind.i.6
        @Override // com.google.gson.v
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Number b(com.google.gson.stream.a aVar) throws IOException {
            JsonToken Io = aVar.Io();
            int i = AnonymousClass23.aWv[Io.ordinal()];
            if (i != 1) {
                switch (i) {
                    case 3:
                        break;
                    case 4:
                        aVar.nextNull();
                        return null;
                    default:
                        throw new u("Expecting number, got: " + Io);
                }
            }
            return new com.google.gson.internal.e(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
            cVar.b(number);
        }
    };
    public static final w aXo = a(Number.class, aXn);
    public static final v<Character> aXp = new v<Character>() { // from class: com.google.gson.internal.bind.i.7
        @Override // com.google.gson.v
        /* renamed from: p, reason: merged with bridge method [inline-methods] */
        public Character b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            String nextString = aVar.nextString();
            if (nextString.length() != 1) {
                throw new u("Expecting character, got: " + nextString);
            }
            return Character.valueOf(nextString.charAt(0));
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Character ch) throws IOException {
            cVar.cr(ch == null ? null : String.valueOf(ch));
        }
    };
    public static final w aXq = a(Character.TYPE, Character.class, aXp);
    public static final v<String> aXr = new v<String>() { // from class: com.google.gson.internal.bind.i.8
        @Override // com.google.gson.v
        /* renamed from: q, reason: merged with bridge method [inline-methods] */
        public String b(com.google.gson.stream.a aVar) throws IOException {
            JsonToken Io = aVar.Io();
            if (Io == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            if (Io == JsonToken.BOOLEAN) {
                return Boolean.toString(aVar.nextBoolean());
            }
            return aVar.nextString();
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, String str) throws IOException {
            cVar.cr(str);
        }
    };
    public static final v<BigDecimal> aXs = new v<BigDecimal>() { // from class: com.google.gson.internal.bind.i.9
        @Override // com.google.gson.v
        /* renamed from: r, reason: merged with bridge method [inline-methods] */
        public BigDecimal b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return new BigDecimal(aVar.nextString());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, BigDecimal bigDecimal) throws IOException {
            cVar.b(bigDecimal);
        }
    };
    public static final v<BigInteger> aXt = new v<BigInteger>() { // from class: com.google.gson.internal.bind.i.10
        @Override // com.google.gson.v
        /* renamed from: s, reason: merged with bridge method [inline-methods] */
        public BigInteger b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                return new BigInteger(aVar.nextString());
            } catch (NumberFormatException e) {
                throw new u(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, BigInteger bigInteger) throws IOException {
            cVar.b(bigInteger);
        }
    };
    public static final w aXu = a(String.class, aXr);
    public static final v<StringBuilder> aXv = new v<StringBuilder>() { // from class: com.google.gson.internal.bind.i.11
        @Override // com.google.gson.v
        /* renamed from: t, reason: merged with bridge method [inline-methods] */
        public StringBuilder b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return new StringBuilder(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, StringBuilder sb) throws IOException {
            cVar.cr(sb == null ? null : sb.toString());
        }
    };
    public static final w aXw = a(StringBuilder.class, aXv);
    public static final v<StringBuffer> aXx = new v<StringBuffer>() { // from class: com.google.gson.internal.bind.i.13
        @Override // com.google.gson.v
        /* renamed from: v, reason: merged with bridge method [inline-methods] */
        public StringBuffer b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return new StringBuffer(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, StringBuffer stringBuffer) throws IOException {
            cVar.cr(stringBuffer == null ? null : stringBuffer.toString());
        }
    };
    public static final w aXy = a(StringBuffer.class, aXx);
    public static final v<URL> aXz = new v<URL>() { // from class: com.google.gson.internal.bind.i.14
        @Override // com.google.gson.v
        /* renamed from: w, reason: merged with bridge method [inline-methods] */
        public URL b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            String nextString = aVar.nextString();
            if ("null".equals(nextString)) {
                return null;
            }
            return new URL(nextString);
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, URL url) throws IOException {
            cVar.cr(url == null ? null : url.toExternalForm());
        }
    };
    public static final w aXA = a(URL.class, aXz);
    public static final v<URI> aXB = new v<URI>() { // from class: com.google.gson.internal.bind.i.15
        @Override // com.google.gson.v
        /* renamed from: x, reason: merged with bridge method [inline-methods] */
        public URI b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            try {
                String nextString = aVar.nextString();
                if ("null".equals(nextString)) {
                    return null;
                }
                return new URI(nextString);
            } catch (URISyntaxException e) {
                throw new l(e);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, URI uri) throws IOException {
            cVar.cr(uri == null ? null : uri.toASCIIString());
        }
    };
    public static final w aXC = a(URI.class, aXB);
    public static final v<InetAddress> aXD = new v<InetAddress>() { // from class: com.google.gson.internal.bind.i.16
        @Override // com.google.gson.v
        /* renamed from: y, reason: merged with bridge method [inline-methods] */
        public InetAddress b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return InetAddress.getByName(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, InetAddress inetAddress) throws IOException {
            cVar.cr(inetAddress == null ? null : inetAddress.getHostAddress());
        }
    };
    public static final w aXE = b(InetAddress.class, aXD);
    public static final v<UUID> aXF = new v<UUID>() { // from class: com.google.gson.internal.bind.i.17
        @Override // com.google.gson.v
        /* renamed from: z, reason: merged with bridge method [inline-methods] */
        public UUID b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return UUID.fromString(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, UUID uuid) throws IOException {
            cVar.cr(uuid == null ? null : uuid.toString());
        }
    };
    public static final w aXG = a(UUID.class, aXF);
    public static final v<Currency> aXH = new v<Currency>() { // from class: com.google.gson.internal.bind.i.18
        @Override // com.google.gson.v
        /* renamed from: A, reason: merged with bridge method [inline-methods] */
        public Currency b(com.google.gson.stream.a aVar) throws IOException {
            return Currency.getInstance(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Currency currency) throws IOException {
            cVar.cr(currency.getCurrencyCode());
        }
    }.HU();
    public static final w aXI = a(Currency.class, aXH);
    public static final w aXJ = new w() { // from class: com.google.gson.internal.bind.TypeAdapters$26
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            if (zxVar.IA() != Timestamp.class) {
                return null;
            }
            final v<T> I = eVar.I(Date.class);
            return (v<T>) new v<Timestamp>() { // from class: com.google.gson.internal.bind.TypeAdapters$26.1
                @Override // com.google.gson.v
                /* renamed from: B, reason: merged with bridge method [inline-methods] */
                public Timestamp b(com.google.gson.stream.a aVar) throws IOException {
                    Date date = (Date) I.b(aVar);
                    if (date != null) {
                        return new Timestamp(date.getTime());
                    }
                    return null;
                }

                @Override // com.google.gson.v
                public void a(com.google.gson.stream.c cVar, Timestamp timestamp) throws IOException {
                    I.a(cVar, (com.google.gson.stream.c) timestamp);
                }
            };
        }
    };
    public static final v<Calendar> aXK = new v<Calendar>() { // from class: com.google.gson.internal.bind.i.19
        private static final String MINUTE = "minute";
        private static final String MONTH = "month";
        private static final String SECOND = "second";
        private static final String YEAR = "year";
        private static final String aXT = "dayOfMonth";
        private static final String aXU = "hourOfDay";

        @Override // com.google.gson.v
        /* renamed from: C, reason: merged with bridge method [inline-methods] */
        public Calendar b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            aVar.beginObject();
            int i = 0;
            int i2 = 0;
            int i3 = 0;
            int i4 = 0;
            int i5 = 0;
            int i6 = 0;
            while (aVar.Io() != JsonToken.END_OBJECT) {
                String nextName = aVar.nextName();
                int nextInt = aVar.nextInt();
                if (YEAR.equals(nextName)) {
                    i = nextInt;
                } else if (MONTH.equals(nextName)) {
                    i2 = nextInt;
                } else if (aXT.equals(nextName)) {
                    i3 = nextInt;
                } else if (aXU.equals(nextName)) {
                    i4 = nextInt;
                } else if (MINUTE.equals(nextName)) {
                    i5 = nextInt;
                } else if (SECOND.equals(nextName)) {
                    i6 = nextInt;
                }
            }
            aVar.endObject();
            return new GregorianCalendar(i, i2, i3, i4, i5, i6);
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Calendar calendar) throws IOException {
            if (calendar == null) {
                cVar.Iz();
                return;
            }
            cVar.Ix();
            cVar.cq(YEAR);
            cVar.aR(calendar.get(1));
            cVar.cq(MONTH);
            cVar.aR(calendar.get(2));
            cVar.cq(aXT);
            cVar.aR(calendar.get(5));
            cVar.cq(aXU);
            cVar.aR(calendar.get(11));
            cVar.cq(MINUTE);
            cVar.aR(calendar.get(12));
            cVar.cq(SECOND);
            cVar.aR(calendar.get(13));
            cVar.Iy();
        }
    };
    public static final w aXL = b(Calendar.class, GregorianCalendar.class, aXK);
    public static final v<Locale> aXM = new v<Locale>() { // from class: com.google.gson.internal.bind.i.20
        @Override // com.google.gson.v
        /* renamed from: D, reason: merged with bridge method [inline-methods] */
        public Locale b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            StringTokenizer stringTokenizer = new StringTokenizer(aVar.nextString(), "_");
            String nextToken = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
            String nextToken2 = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
            String nextToken3 = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
            if (nextToken2 == null && nextToken3 == null) {
                return new Locale(nextToken);
            }
            if (nextToken3 == null) {
                return new Locale(nextToken, nextToken2);
            }
            return new Locale(nextToken, nextToken2, nextToken3);
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Locale locale) throws IOException {
            cVar.cr(locale == null ? null : locale.toString());
        }
    };
    public static final w aXN = a(Locale.class, aXM);
    public static final v<k> aXO = new v<k>() { // from class: com.google.gson.internal.bind.i.21
        @Override // com.google.gson.v
        /* renamed from: E, reason: merged with bridge method [inline-methods] */
        public k b(com.google.gson.stream.a aVar) throws IOException {
            switch (AnonymousClass23.aWv[aVar.Io().ordinal()]) {
                case 1:
                    return new q((Number) new com.google.gson.internal.e(aVar.nextString()));
                case 2:
                    return new q(Boolean.valueOf(aVar.nextBoolean()));
                case 3:
                    return new q(aVar.nextString());
                case 4:
                    aVar.nextNull();
                    return m.aUW;
                case 5:
                    com.google.gson.h hVar = new com.google.gson.h();
                    aVar.beginArray();
                    while (aVar.hasNext()) {
                        hVar.b(b(aVar));
                    }
                    aVar.endArray();
                    return hVar;
                case 6:
                    n nVar = new n();
                    aVar.beginObject();
                    while (aVar.hasNext()) {
                        nVar.a(aVar.nextName(), b(aVar));
                    }
                    aVar.endObject();
                    return nVar;
                default:
                    throw new IllegalArgumentException();
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, k kVar) throws IOException {
            if (kVar == null || kVar.HH()) {
                cVar.Iz();
                return;
            }
            if (kVar.HG()) {
                q HK = kVar.HK();
                if (HK.HR()) {
                    cVar.b(HK.Hv());
                    return;
                } else if (HK.HQ()) {
                    cVar.bL(HK.getAsBoolean());
                    return;
                } else {
                    cVar.cr(HK.Hw());
                    return;
                }
            }
            if (kVar.HE()) {
                cVar.Iv();
                Iterator<k> it = kVar.HJ().iterator();
                while (it.hasNext()) {
                    a(cVar, it.next());
                }
                cVar.Iw();
                return;
            }
            if (kVar.HF()) {
                cVar.Ix();
                for (Map.Entry<String, k> entry : kVar.HI().entrySet()) {
                    cVar.cq(entry.getKey());
                    a(cVar, entry.getValue());
                }
                cVar.Iy();
                return;
            }
            throw new IllegalArgumentException("Couldn't write " + kVar.getClass());
        }
    };
    public static final w aXP = b(k.class, aXO);
    public static final w aXQ = new w() { // from class: com.google.gson.internal.bind.TypeAdapters$30
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            Class<? super T> IA = zxVar.IA();
            if (!Enum.class.isAssignableFrom(IA) || IA == Enum.class) {
                return null;
            }
            if (!IA.isEnum()) {
                IA = IA.getSuperclass();
            }
            return new i.a(IA);
        }
    };

    private i() {
        throw new UnsupportedOperationException();
    }

    /* compiled from: TypeAdapters.java */
    /* renamed from: com.google.gson.internal.bind.i$23, reason: invalid class name */
    static /* synthetic */ class AnonymousClass23 {
        static final /* synthetic */ int[] aWv = new int[JsonToken.values().length];

        static {
            try {
                aWv[JsonToken.NUMBER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                aWv[JsonToken.BOOLEAN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                aWv[JsonToken.STRING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                aWv[JsonToken.NULL.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                aWv[JsonToken.BEGIN_ARRAY.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                aWv[JsonToken.BEGIN_OBJECT.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                aWv[JsonToken.END_DOCUMENT.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                aWv[JsonToken.NAME.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                aWv[JsonToken.END_OBJECT.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                aWv[JsonToken.END_ARRAY.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* compiled from: TypeAdapters.java */
    static final class a<T extends Enum<T>> extends v<T> {
        private final Map<String, T> aYc = new HashMap();
        private final Map<T, String> aYd = new HashMap();

        public a(Class<T> cls) {
            try {
                for (T t : cls.getEnumConstants()) {
                    String name = t.name();
                    zt ztVar = (zt) cls.getField(name).getAnnotation(zt.class);
                    if (ztVar != null) {
                        name = ztVar.value();
                        for (String str : ztVar.HY()) {
                            this.aYc.put(str, t);
                        }
                    }
                    this.aYc.put(name, t);
                    this.aYd.put(t, name);
                }
            } catch (NoSuchFieldException e) {
                throw new AssertionError(e);
            }
        }

        @Override // com.google.gson.v
        /* renamed from: I, reason: merged with bridge method [inline-methods] */
        public T b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            return this.aYc.get(aVar.nextString());
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, T t) throws IOException {
            cVar.cr(t == null ? null : this.aYd.get(t));
        }
    }

    public static <TT> w a(final zx<TT> zxVar, final v<TT> vVar) {
        return new w() { // from class: com.google.gson.internal.bind.TypeAdapters$31
            @Override // com.google.gson.w
            public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar2) {
                if (zxVar2.equals(zx.this)) {
                    return vVar;
                }
                return null;
            }
        };
    }

    public static <TT> w a(final Class<TT> cls, final v<TT> vVar) {
        return new w() { // from class: com.google.gson.internal.bind.TypeAdapters$32
            @Override // com.google.gson.w
            public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
                if (zxVar.IA() == cls) {
                    return vVar;
                }
                return null;
            }

            public String toString() {
                return "Factory[type=" + cls.getName() + ",adapter=" + vVar + "]";
            }
        };
    }

    public static <TT> w a(final Class<TT> cls, final Class<TT> cls2, final v<? super TT> vVar) {
        return new w() { // from class: com.google.gson.internal.bind.TypeAdapters$33
            @Override // com.google.gson.w
            public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
                Class<? super T> IA = zxVar.IA();
                if (IA == cls || IA == cls2) {
                    return vVar;
                }
                return null;
            }

            public String toString() {
                return "Factory[type=" + cls2.getName() + ckn.ANY_NON_NULL_MARKER + cls.getName() + ",adapter=" + vVar + "]";
            }
        };
    }

    public static <TT> w b(final Class<TT> cls, final Class<? extends TT> cls2, final v<? super TT> vVar) {
        return new w() { // from class: com.google.gson.internal.bind.TypeAdapters$34
            @Override // com.google.gson.w
            public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
                Class<? super T> IA = zxVar.IA();
                if (IA == cls || IA == cls2) {
                    return vVar;
                }
                return null;
            }

            public String toString() {
                return "Factory[type=" + cls.getName() + ckn.ANY_NON_NULL_MARKER + cls2.getName() + ",adapter=" + vVar + "]";
            }
        };
    }

    public static <T1> w b(final Class<T1> cls, final v<T1> vVar) {
        return new w() { // from class: com.google.gson.internal.bind.TypeAdapters$35
            @Override // com.google.gson.w
            public <T2> v<T2> a(com.google.gson.e eVar, zx<T2> zxVar) {
                final Class<? super T2> IA = zxVar.IA();
                if (cls.isAssignableFrom(IA)) {
                    return (v<T2>) new v<T1>() { // from class: com.google.gson.internal.bind.TypeAdapters$35.1
                        @Override // com.google.gson.v
                        public void a(com.google.gson.stream.c cVar, T1 t1) throws IOException {
                            vVar.a(cVar, (com.google.gson.stream.c) t1);
                        }

                        @Override // com.google.gson.v
                        public T1 b(com.google.gson.stream.a aVar) throws IOException {
                            T1 t1 = (T1) vVar.b(aVar);
                            if (t1 == null || IA.isInstance(t1)) {
                                return t1;
                            }
                            throw new u("Expected a " + IA.getName() + " but was " + t1.getClass().getName());
                        }
                    };
                }
                return null;
            }

            public String toString() {
                return "Factory[typeHierarchy=" + cls.getName() + ",adapter=" + vVar + "]";
            }
        };
    }
}
