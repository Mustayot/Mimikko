package com.google.gson;

import java.math.BigDecimal;
import java.math.BigInteger;

/* compiled from: JsonPrimitive.java */
/* loaded from: classes.dex */
public final class q extends k {
    private static final Class<?>[] aUY = {Integer.TYPE, Long.TYPE, Short.TYPE, Float.TYPE, Double.TYPE, Byte.TYPE, Boolean.TYPE, Character.TYPE, Integer.class, Long.class, Short.class, Float.class, Double.class, Byte.class, Boolean.class, Character.class};
    private Object value;

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.google.gson.k
    /* renamed from: HP, reason: merged with bridge method [inline-methods] */
    public q HD() {
        return this;
    }

    public q(Boolean bool) {
        setValue(bool);
    }

    public q(Number number) {
        setValue(number);
    }

    public q(String str) {
        setValue(str);
    }

    public q(Character ch) {
        setValue(ch);
    }

    q(Object obj) {
        setValue(obj);
    }

    void setValue(Object obj) {
        if (obj instanceof Character) {
            this.value = String.valueOf(((Character) obj).charValue());
        } else {
            com.google.gson.internal.a.checkArgument((obj instanceof Number) || Y(obj));
            this.value = obj;
        }
    }

    public boolean HQ() {
        return this.value instanceof Boolean;
    }

    @Override // com.google.gson.k
    Boolean HM() {
        return (Boolean) this.value;
    }

    @Override // com.google.gson.k
    public boolean getAsBoolean() {
        if (HQ()) {
            return HM().booleanValue();
        }
        return Boolean.parseBoolean(Hw());
    }

    public boolean HR() {
        return this.value instanceof Number;
    }

    @Override // com.google.gson.k
    public Number Hv() {
        return this.value instanceof String ? new com.google.gson.internal.e((String) this.value) : (Number) this.value;
    }

    public boolean HS() {
        return this.value instanceof String;
    }

    @Override // com.google.gson.k
    public String Hw() {
        if (HR()) {
            return Hv().toString();
        }
        if (HQ()) {
            return HM().toString();
        }
        return (String) this.value;
    }

    @Override // com.google.gson.k
    public double getAsDouble() {
        return HR() ? Hv().doubleValue() : Double.parseDouble(Hw());
    }

    @Override // com.google.gson.k
    public BigDecimal Hx() {
        return this.value instanceof BigDecimal ? (BigDecimal) this.value : new BigDecimal(this.value.toString());
    }

    @Override // com.google.gson.k
    public BigInteger Hy() {
        return this.value instanceof BigInteger ? (BigInteger) this.value : new BigInteger(this.value.toString());
    }

    @Override // com.google.gson.k
    public float Hz() {
        return HR() ? Hv().floatValue() : Float.parseFloat(Hw());
    }

    @Override // com.google.gson.k
    public long getAsLong() {
        return HR() ? Hv().longValue() : Long.parseLong(Hw());
    }

    @Override // com.google.gson.k
    public short HC() {
        return HR() ? Hv().shortValue() : Short.parseShort(Hw());
    }

    @Override // com.google.gson.k
    public int getAsInt() {
        return HR() ? Hv().intValue() : Integer.parseInt(Hw());
    }

    @Override // com.google.gson.k
    public byte HA() {
        return HR() ? Hv().byteValue() : Byte.parseByte(Hw());
    }

    @Override // com.google.gson.k
    public char HB() {
        return Hw().charAt(0);
    }

    private static boolean Y(Object obj) {
        if (obj instanceof String) {
            return true;
        }
        Class<?> cls = obj.getClass();
        for (Class<?> cls2 : aUY) {
            if (cls2.isAssignableFrom(cls)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        if (this.value == null) {
            return 31;
        }
        if (a(this)) {
            long longValue = Hv().longValue();
            return (int) ((longValue >>> 32) ^ longValue);
        }
        if (this.value instanceof Number) {
            long doubleToLongBits = Double.doubleToLongBits(Hv().doubleValue());
            return (int) ((doubleToLongBits >>> 32) ^ doubleToLongBits);
        }
        return this.value.hashCode();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        q qVar = (q) obj;
        if (this.value == null) {
            return qVar.value == null;
        }
        if (a(this) && a(qVar)) {
            return Hv().longValue() == qVar.Hv().longValue();
        }
        if ((this.value instanceof Number) && (qVar.value instanceof Number)) {
            double doubleValue = Hv().doubleValue();
            double doubleValue2 = qVar.Hv().doubleValue();
            if (doubleValue != doubleValue2) {
                return Double.isNaN(doubleValue) && Double.isNaN(doubleValue2);
            }
            return true;
        }
        return this.value.equals(qVar.value);
    }

    private static boolean a(q qVar) {
        if (!(qVar.value instanceof Number)) {
            return false;
        }
        Number number = (Number) qVar.value;
        return (number instanceof BigInteger) || (number instanceof Long) || (number instanceof Integer) || (number instanceof Short) || (number instanceof Byte);
    }
}
