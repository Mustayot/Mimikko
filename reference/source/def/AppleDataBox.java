/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acr
 * 原始类名 : AppleDataBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.HashMap;
import java.util.Locale;

/* compiled from: AppleDataBox.java */
/* loaded from: classes3.dex */
public abstract class AppleDataBox extends AbstractBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static HashMap<String, String> bhV;
    int bhS;
    int bhT;
    int bhU;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleDataBox.java", acr.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguageString", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "", "", "", "java.lang.String"), 25);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getDataType", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "", "", "", "int"), 43);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDataCountry", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "", "", "", "int"), 47);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setDataCountry", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "int", "dataCountry", "", "void"), 51);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getDataLanguage", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "", "", "", "int"), 55);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setDataLanguage", "com.googlecode.mp4parser.boxes.apple.AppleDataBox", "int", "dataLanguage", "", "void"), 59);
    }

    protected abstract byte[] Lr();

    protected abstract int Ls();

    protected abstract void S(ByteBuffer byteBuffer);

    protected acr(String str, int i) {
        super(str);
        this.bhS = i;
    }

    public String Lt() {
        aau.JG().a(chf.a(aKo, this, this));
        HashMap<String, String> hashMap = bhV;
        StringBuilder sb = new StringBuilder();
        sb.append(this.bhU);
        String str = hashMap.get(sb.toString());
        if (str != null) {
            return str;
        }
        ByteBuffer wrap = ByteBuffer.wrap(new byte[2]);
        so.d(wrap, this.bhU);
        wrap.reset();
        return new Locale(sm.x(wrap)).getDisplayLanguage();
    }

    @Override // def.aal
    protected long BS() {
        return Ls() + 16;
    }

    public int getDataType() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.bhS;
    }

    public int Lu() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhT;
    }

    public void fZ(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bhT = i;
    }

    public int Lv() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bhU;
    }

    public void ga(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.bhU = i;
    }

    @aaw
    protected ByteBuffer T(ByteBuffer byteBuffer) {
        int i = byteBuffer.getInt();
        byteBuffer.getInt();
        this.bhS = byteBuffer.getInt();
        this.bhT = byteBuffer.getShort();
        if (this.bhT < 0) {
            this.bhT += 65536;
        }
        this.bhU = byteBuffer.getShort();
        if (this.bhU < 0) {
            this.bhU += 65536;
        }
        int i2 = i - 16;
        ByteBuffer byteBuffer2 = (ByteBuffer) byteBuffer.duplicate().slice().limit(i2);
        byteBuffer.position(i2 + byteBuffer.position());
        return byteBuffer2;
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        S(T(byteBuffer));
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        U(byteBuffer);
        byteBuffer.put(Lr());
    }

    @aaw
    protected void U(ByteBuffer byteBuffer) {
        byteBuffer.putInt(Ls() + 16);
        byteBuffer.put("data".getBytes());
        byteBuffer.putInt(this.bhS);
        so.d(byteBuffer, this.bhT);
        so.d(byteBuffer, this.bhU);
    }

    static {
        BT();
        bhV = new HashMap<>();
        bhV.put("0", "English");
        bhV.put("1", "French");
        bhV.put("2", "German");
        bhV.put("3", "Italian");
        bhV.put("4", "Dutch");
        bhV.put("5", "Swedish");
        bhV.put("6", "Spanish");
        bhV.put("7", "Danish");
        bhV.put("8", "Portuguese");
        bhV.put("9", "Norwegian");
        bhV.put("10", "Hebrew");
        bhV.put("11", "Japanese");
        bhV.put("12", "Arabic");
        bhV.put("13", "Finnish");
        bhV.put("14", "Greek");
        bhV.put("15", "Icelandic");
        bhV.put("16", "Maltese");
        bhV.put("17", "Turkish");
        bhV.put("18", "Croatian");
        bhV.put("19", "Traditional_Chinese");
        bhV.put("20", "Urdu");
        bhV.put("21", "Hindi");
        bhV.put("22", "Thai");
        bhV.put("23", "Korean");
        bhV.put("24", "Lithuanian");
        bhV.put("25", "Polish");
        bhV.put("26", "Hungarian");
        bhV.put("27", "Estonian");
        bhV.put("28", "Lettish");
        bhV.put("29", "Sami");
        bhV.put("30", "Faroese");
        bhV.put("31", "Farsi");
        bhV.put("32", "Russian");
        bhV.put("33", "Simplified_Chinese");
        bhV.put("34", "Flemish");
        bhV.put("35", "Irish");
        bhV.put("36", "Albanian");
        bhV.put("37", "Romanian");
        bhV.put("38", "Czech");
        bhV.put("39", "Slovak");
        bhV.put("40", "Slovenian");
        bhV.put("41", "Yiddish");
        bhV.put("42", "Serbian");
        bhV.put("43", "Macedonian");
        bhV.put("44", "Bulgarian");
        bhV.put("45", "Ukrainian");
        bhV.put("46", "Belarusian");
        bhV.put("47", "Uzbek");
        bhV.put("48", "Kazakh");
        bhV.put("49", "Azerbaijani");
        bhV.put("50", "AzerbaijanAr");
        bhV.put("51", "Armenian");
        bhV.put("52", "Georgian");
        bhV.put("53", "Moldavian");
        bhV.put("54", "Kirghiz");
        bhV.put("55", "Tajiki");
        bhV.put("56", "Turkmen");
        bhV.put("57", "Mongolian");
        bhV.put("58", "MongolianCyr");
        bhV.put("59", "Pashto");
        bhV.put("60", "Kurdish");
        bhV.put("61", "Kashmiri");
        bhV.put("62", "Sindhi");
        bhV.put("63", "Tibetan");
        bhV.put("64", "Nepali");
        bhV.put("65", "Sanskrit");
        bhV.put("66", "Marathi");
        bhV.put("67", "Bengali");
        bhV.put("68", "Assamese");
        bhV.put("69", "Gujarati");
        bhV.put("70", "Punjabi");
        bhV.put("71", "Oriya");
        bhV.put("72", "Malayalam");
        bhV.put("73", "Kannada");
        bhV.put("74", "Tamil");
        bhV.put("75", "Telugu");
        bhV.put("76", "Sinhala");
        bhV.put("77", "Burmese");
        bhV.put("78", "Khmer");
        bhV.put("79", "Lao");
        bhV.put("80", "Vietnamese");
        bhV.put("81", "Indonesian");
        bhV.put("82", "Tagalog");
        bhV.put("83", "MalayRoman");
        bhV.put("84", "MalayArabic");
        bhV.put("85", "Amharic");
        bhV.put("87", "Galla");
        bhV.put("87", "Oromo");
        bhV.put("88", "Somali");
        bhV.put("89", "Swahili");
        bhV.put("90", "Kinyarwanda");
        bhV.put("91", "Rundi");
        bhV.put("92", "Nyanja");
        bhV.put("93", "Malagasy");
        bhV.put("94", "Esperanto");
        bhV.put("128", "Welsh");
        bhV.put("129", "Basque");
        bhV.put("130", "Catalan");
        bhV.put("131", "Latin");
        bhV.put("132", "Quechua");
        bhV.put("133", "Guarani");
        bhV.put("134", "Aymara");
        bhV.put("135", "Tatar");
        bhV.put("136", "Uighur");
        bhV.put("137", "Dzongkha");
        bhV.put("138", "JavaneseRom");
        bhV.put("32767", "Unspecified");
    }
}
