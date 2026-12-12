/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aek
 * 原始类名 : CencEncryptingSampleList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aek.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CencSampleAuxiliaryDataFormat;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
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
import javax.crypto.ShortBufferException;
import javax.crypto.spec.IvParameterSpec;

/* compiled from: CencEncryptingSampleList.java */
/* loaded from: classes3.dex */
public class CencEncryptingSampleList extends AbstractList<abd> {
    private final String bcF;
    List<abd> biT;
    Cipher biU;
    List<bni> biV;
    ahg<Integer, SecretKey> biW;

    public aek(SecretKey secretKey, List<abd> list, List<bni> list2) {
        this(new RangeStartMap(0, secretKey), list, list2, "cenc");
    }

    public aek(ahg<Integer, SecretKey> ahgVar, List<abd> list, List<bni> list2, String str) {
        this.biW = new RangeStartMap<>();
        this.biV = list2;
        this.biW = ahgVar;
        this.bcF = str;
        this.biT = list;
        try {
            if ("cenc".equals(str)) {
                this.biU = Cipher.getInstance("AES/CTR/NoPadding");
            } else {
                if ("cbc1".equals(str)) {
                    this.biU = Cipher.getInstance("AES/CBC/NoPadding");
                    return;
                }
                throw new RuntimeException("Only cenc & cbc1 is supported as encryptionAlgo");
            }
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        } catch (NoSuchPaddingException e2) {
            throw new RuntimeException(e2);
        }
    }

    @Override // java.util.AbstractList, java.util.List
    /* renamed from: eg, reason: merged with bridge method [inline-methods] */
    public abd get(int i) {
        abd abdVar = this.biT.get(i);
        return this.biW.get(Integer.valueOf(i)) != null ? new R(this, abdVar, this.biV.get(i), this.biU, this.biW.get(Integer.valueOf(i)), null) : abdVar;
    }

    protected void a(byte[] bArr, SecretKey secretKey) {
        try {
            byte[] bArr2 = new byte[16];
            System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
            this.biU.init(1, secretKey, new IvParameterSpec(bArr2));
        } catch (InvalidAlgorithmParameterException e) {
            throw new RuntimeException(e);
        } catch (InvalidKeyException e2) {
            throw new RuntimeException(e2);
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        return this.biT.size();
    }

    /* compiled from: CencEncryptingSampleList.java */
    private class R implements Sample {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final Cipher biU;
        private final abd biX;
        private final bni biY;
        private final SecretKey biZ;

        /* synthetic */ a(aek aekVar, abd abdVar, bni bniVar, Cipher cipher, SecretKey secretKey, a aVar) {
            this(abdVar, bniVar, cipher, secretKey);
        }

        private a(abd abdVar, bni bniVar, Cipher cipher, SecretKey secretKey) {
            this.biX = abdVar;
            this.biY = bniVar;
            this.biU = cipher;
            this.biZ = secretKey;
        }

        @Override // def.abd
        public void c(WritableByteChannel writableByteChannel) throws IOException {
            ByteBuffer byteBuffer = (ByteBuffer) this.biX.asByteBuffer().rewind();
            aek.this.a(this.biY.iv, this.biZ);
            try {
                if (this.biY.dzD != null && this.biY.dzD.length > 0) {
                    byte[] bArr = new byte[byteBuffer.limit()];
                    byteBuffer.get(bArr);
                    int i = 0;
                    for (bni.j jVar : this.biY.dzD) {
                        int aEE = i + jVar.aEE();
                        if (jVar.aEF() > 0) {
                            this.biU.update(bArr, aEE, agv.bA(jVar.aEF()), bArr, aEE);
                            i = (int) (aEE + jVar.aEF());
                        } else {
                            i = aEE;
                        }
                    }
                    writableByteChannel.write(ByteBuffer.wrap(bArr));
                } else {
                    byte[] bArr2 = new byte[byteBuffer.limit()];
                    byteBuffer.get(bArr2);
                    if (!"cbc1".equals(aek.this.bcF)) {
                        if ("cenc".equals(aek.this.bcF)) {
                            writableByteChannel.write(ByteBuffer.wrap(this.biU.doFinal(bArr2)));
                        }
                    } else {
                        int length = (bArr2.length / 16) * 16;
                        writableByteChannel.write(ByteBuffer.wrap(this.biU.doFinal(bArr2, 0, length)));
                        writableByteChannel.write(ByteBuffer.wrap(bArr2, length, bArr2.length - length));
                    }
                }
                byteBuffer.rewind();
            } catch (BadPaddingException e) {
                throw new RuntimeException(e);
            } catch (IllegalBlockSizeException e2) {
                throw new RuntimeException(e2);
            } catch (ShortBufferException e3) {
                throw new RuntimeException(e3);
            }
        }

        @Override // def.abd
        public long getSize() {
            return this.biX.getSize();
        }

        @Override // def.abd
        public ByteBuffer asByteBuffer() {
            ByteBuffer byteBuffer = (ByteBuffer) this.biX.asByteBuffer().rewind();
            ByteBuffer allocate = ByteBuffer.allocate(byteBuffer.limit());
            bni bniVar = this.biY;
            aek.this.a(this.biY.iv, this.biZ);
            try {
                if (bniVar.dzD != null) {
                    for (bni.j jVar : bniVar.dzD) {
                        byte[] bArr = new byte[jVar.aEE()];
                        byteBuffer.get(bArr);
                        allocate.put(bArr);
                        if (jVar.aEF() > 0) {
                            byte[] bArr2 = new byte[agv.bA(jVar.aEF())];
                            byteBuffer.get(bArr2);
                            allocate.put(this.biU.update(bArr2));
                        }
                    }
                } else {
                    byte[] bArr3 = new byte[byteBuffer.limit()];
                    byteBuffer.get(bArr3);
                    if (!"cbc1".equals(aek.this.bcF)) {
                        if ("cenc".equals(aek.this.bcF)) {
                            allocate.put(this.biU.doFinal(bArr3));
                        }
                    } else {
                        int length = (bArr3.length / 16) * 16;
                        allocate.put(this.biU.doFinal(bArr3, 0, length));
                        allocate.put(bArr3, length, bArr3.length - length);
                    }
                }
                byteBuffer.rewind();
                allocate.rewind();
                return allocate;
            } catch (BadPaddingException e) {
                throw new RuntimeException(e);
            } catch (IllegalBlockSizeException e2) {
                throw new RuntimeException(e2);
            }
        }
    }
}
