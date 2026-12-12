/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aej
 * 原始类名 : CencDecryptingSampleList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aej.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CencSampleAuxiliaryDataFormat;
import java.nio.ByteBuffer;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.AbstractList;
import java.util.List;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.spec.IvParameterSpec;

/* compiled from: CencDecryptingSampleList.java */
/* loaded from: classes3.dex */
public class CencDecryptingSampleList extends AbstractList<abd> {
    String bcF;
    List<bni> biR;
    ahg<Integer, SecretKey> biS;
    List<abd> biT;

    public aej(SecretKey secretKey, List<abd> list, List<bni> list2) {
        this(new RangeStartMap(0, secretKey), list, list2, "cenc");
    }

    public aej(ahg<Integer, SecretKey> ahgVar, List<abd> list, List<bni> list2, String str) {
        this.biS = new RangeStartMap<>();
        this.biR = list2;
        this.biS = ahgVar;
        this.biT = list;
        this.bcF = str;
    }

    Cipher a(SecretKey secretKey, byte[] bArr) {
        byte[] bArr2 = new byte[16];
        System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
        try {
            if ("cenc".equals(this.bcF)) {
                Cipher cipher = Cipher.getInstance("AES/CTR/NoPadding");
                cipher.init(2, secretKey, new IvParameterSpec(bArr2));
                return cipher;
            }
            if ("cbc1".equals(this.bcF)) {
                Cipher cipher2 = Cipher.getInstance("AES/CBC/NoPadding");
                cipher2.init(2, secretKey, new IvParameterSpec(bArr2));
                return cipher2;
            }
            throw new RuntimeException("Only cenc & cbc1 is supported as encryptionAlgo");
        } catch (InvalidAlgorithmParameterException e) {
            throw new RuntimeException(e);
        } catch (InvalidKeyException e2) {
            throw new RuntimeException(e2);
        } catch (NoSuchAlgorithmException e3) {
            throw new RuntimeException(e3);
        } catch (NoSuchPaddingException e4) {
            throw new RuntimeException(e4);
        }
    }

    @Override // java.util.AbstractList, java.util.List
    /* renamed from: eg, reason: merged with bridge method [inline-methods] */
    public abd get(int i) {
        if (this.biS.get(Integer.valueOf(i)) != null) {
            abd abdVar = this.biT.get(i);
            ByteBuffer asByteBuffer = abdVar.asByteBuffer();
            asByteBuffer.rewind();
            ByteBuffer allocate = ByteBuffer.allocate(asByteBuffer.limit());
            bni bniVar = this.biR.get(i);
            Cipher a = a(this.biS.get(Integer.valueOf(i)), bniVar.iv);
            try {
                if (bniVar.dzD != null && bniVar.dzD.length > 0) {
                    for (bni.j jVar : bniVar.dzD) {
                        int aEE = jVar.aEE();
                        int bA = agv.bA(jVar.aEF());
                        byte[] bArr = new byte[aEE];
                        asByteBuffer.get(bArr);
                        allocate.put(bArr);
                        if (bA > 0) {
                            byte[] bArr2 = new byte[bA];
                            asByteBuffer.get(bArr2);
                            allocate.put(a.update(bArr2));
                        }
                    }
                    if (asByteBuffer.remaining() > 0) {
                        System.err.println("Decrypted sample but still data remaining: " + abdVar.getSize());
                    }
                    allocate.put(a.doFinal());
                } else {
                    byte[] bArr3 = new byte[asByteBuffer.limit()];
                    asByteBuffer.get(bArr3);
                    if ("cbc1".equals(this.bcF)) {
                        int length = (bArr3.length / 16) * 16;
                        allocate.put(a.doFinal(bArr3, 0, length));
                        allocate.put(bArr3, length, bArr3.length - length);
                    } else if ("cenc".equals(this.bcF)) {
                        allocate.put(a.doFinal(bArr3));
                    }
                }
                asByteBuffer.rewind();
                allocate.rewind();
                return new SampleImpl(allocate);
            } catch (BadPaddingException e) {
                throw new RuntimeException(e);
            } catch (IllegalBlockSizeException e2) {
                throw new RuntimeException(e2);
            }
        }
        return this.biT.get(i);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        return this.biT.size();
    }
}
