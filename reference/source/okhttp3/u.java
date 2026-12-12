package okhttp3;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import javax.annotation.Nullable;
import okhttp3.internal.Util;
import okhttp3.internal.http.HttpDate;

/* compiled from: Headers.java */
/* loaded from: classes.dex */
public final class u {
    private final String[] dWX;

    u(a aVar) {
        this.dWX = (String[]) aVar.dWY.toArray(new String[aVar.dWY.size()]);
    }

    private u(String[] strArr) {
        this.dWX = strArr;
    }

    @Nullable
    public String get(String str) {
        return d(this.dWX, str);
    }

    @Nullable
    public Date of(String str) {
        String str2 = get(str);
        if (str2 != null) {
            return HttpDate.parse(str2);
        }
        return null;
    }

    public int size() {
        return this.dWX.length / 2;
    }

    public String sh(int i) {
        return this.dWX[i * 2];
    }

    public String sj(int i) {
        return this.dWX[(i * 2) + 1];
    }

    public Set<String> aSz() {
        TreeSet treeSet = new TreeSet(String.CASE_INSENSITIVE_ORDER);
        int size = size();
        for (int i = 0; i < size; i++) {
            treeSet.add(sh(i));
        }
        return Collections.unmodifiableSet(treeSet);
    }

    public List<String> og(String str) {
        int size = size();
        ArrayList arrayList = null;
        for (int i = 0; i < size; i++) {
            if (str.equalsIgnoreCase(sh(i))) {
                if (arrayList == null) {
                    arrayList = new ArrayList(2);
                }
                arrayList.add(sj(i));
            }
        }
        if (arrayList != null) {
            return Collections.unmodifiableList(arrayList);
        }
        return Collections.emptyList();
    }

    public long aSA() {
        long length = this.dWX.length * 2;
        for (int i = 0; i < this.dWX.length; i++) {
            length += this.dWX[i].length();
        }
        return length;
    }

    public a aSB() {
        a aVar = new a();
        Collections.addAll(aVar.dWY, this.dWX);
        return aVar;
    }

    public boolean equals(@Nullable Object obj) {
        return (obj instanceof u) && Arrays.equals(((u) obj).dWX, this.dWX);
    }

    public int hashCode() {
        return Arrays.hashCode(this.dWX);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        int size = size();
        for (int i = 0; i < size; i++) {
            sb.append(sh(i));
            sb.append(": ");
            sb.append(sj(i));
            sb.append("\n");
        }
        return sb.toString();
    }

    public Map<String, List<String>> aSC() {
        TreeMap treeMap = new TreeMap(String.CASE_INSENSITIVE_ORDER);
        int size = size();
        for (int i = 0; i < size; i++) {
            String lowerCase = sh(i).toLowerCase(Locale.US);
            List list = (List) treeMap.get(lowerCase);
            if (list == null) {
                list = new ArrayList(2);
                treeMap.put(lowerCase, list);
            }
            list.add(sj(i));
        }
        return treeMap;
    }

    private static String d(String[] strArr, String str) {
        for (int length = strArr.length - 2; length >= 0; length -= 2) {
            if (str.equalsIgnoreCase(strArr[length])) {
                return strArr[length + 1];
            }
        }
        return null;
    }

    public static u B(String... strArr) {
        if (strArr == null) {
            throw new NullPointerException("namesAndValues == null");
        }
        if (strArr.length % 2 != 0) {
            throw new IllegalArgumentException("Expected alternating header names and values");
        }
        String[] strArr2 = (String[]) strArr.clone();
        for (int i = 0; i < strArr2.length; i++) {
            if (strArr2[i] == null) {
                throw new IllegalArgumentException("Headers cannot be null");
            }
            strArr2[i] = strArr2[i].trim();
        }
        for (int i2 = 0; i2 < strArr2.length; i2 += 2) {
            String str = strArr2[i2];
            String str2 = strArr2[i2 + 1];
            if (str.length() == 0 || str.indexOf(0) != -1 || str2.indexOf(0) != -1) {
                throw new IllegalArgumentException("Unexpected header: " + str + ": " + str2);
            }
        }
        return new u(strArr2);
    }

    public static u N(Map<String, String> map) {
        if (map == null) {
            throw new NullPointerException("headers == null");
        }
        String[] strArr = new String[map.size() * 2];
        int i = 0;
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (entry.getKey() == null || entry.getValue() == null) {
                throw new IllegalArgumentException("Headers cannot be null");
            }
            String trim = entry.getKey().trim();
            String trim2 = entry.getValue().trim();
            if (trim.length() == 0 || trim.indexOf(0) != -1 || trim2.indexOf(0) != -1) {
                throw new IllegalArgumentException("Unexpected header: " + trim + ": " + trim2);
            }
            strArr[i] = trim;
            strArr[i + 1] = trim2;
            i += 2;
        }
        return new u(strArr);
    }

    /* compiled from: Headers.java */
    /* loaded from: classes2.dex */
    public static final class a {
        final List<String> dWY = new ArrayList(20);

        a oh(String str) {
            int indexOf = str.indexOf(":", 1);
            if (indexOf != -1) {
                return aG(str.substring(0, indexOf), str.substring(indexOf + 1));
            }
            if (str.startsWith(":")) {
                return aG("", str.substring(1));
            }
            return aG("", str);
        }

        public a oi(String str) {
            int indexOf = str.indexOf(":");
            if (indexOf == -1) {
                throw new IllegalArgumentException("Unexpected header: " + str);
            }
            return aF(str.substring(0, indexOf).trim(), str.substring(indexOf + 1));
        }

        public a aF(String str, String str2) {
            aI(str, str2);
            return aG(str, str2);
        }

        public a b(u uVar) {
            int size = uVar.size();
            for (int i = 0; i < size; i++) {
                aG(uVar.sh(i), uVar.sj(i));
            }
            return this;
        }

        a aG(String str, String str2) {
            this.dWY.add(str);
            this.dWY.add(str2.trim());
            return this;
        }

        public a oj(String str) {
            int i = 0;
            while (i < this.dWY.size()) {
                if (str.equalsIgnoreCase(this.dWY.get(i))) {
                    this.dWY.remove(i);
                    this.dWY.remove(i);
                    i -= 2;
                }
                i += 2;
            }
            return this;
        }

        public a aH(String str, String str2) {
            aI(str, str2);
            oj(str);
            aG(str, str2);
            return this;
        }

        private void aI(String str, String str2) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (str.isEmpty()) {
                throw new IllegalArgumentException("name is empty");
            }
            int length = str.length();
            for (int i = 0; i < length; i++) {
                char charAt = str.charAt(i);
                if (charAt <= ' ' || charAt >= 127) {
                    throw new IllegalArgumentException(Util.format("Unexpected char %#04x at %d in header name: %s", Integer.valueOf(charAt), Integer.valueOf(i), str));
                }
            }
            if (str2 == null) {
                throw new NullPointerException("value for name " + str + " == null");
            }
            int length2 = str2.length();
            for (int i2 = 0; i2 < length2; i2++) {
                char charAt2 = str2.charAt(i2);
                if ((charAt2 <= 31 && charAt2 != '\t') || charAt2 >= 127) {
                    throw new IllegalArgumentException(Util.format("Unexpected char %#04x at %d in %s value: %s", Integer.valueOf(charAt2), Integer.valueOf(i2), str, str2));
                }
            }
        }

        public String get(String str) {
            for (int size = this.dWY.size() - 2; size >= 0; size -= 2) {
                if (str.equalsIgnoreCase(this.dWY.get(size))) {
                    return this.dWY.get(size + 1);
                }
            }
            return null;
        }

        public u aSD() {
            return new u(this);
        }
    }
}
