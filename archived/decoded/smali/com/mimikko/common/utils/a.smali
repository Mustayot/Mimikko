.class public Lcom/mimikko/common/utils/a;
.super Ljava/lang/Object;
.source "AESUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AESUtils"

.field private static final TYPE:Ljava/lang/String; = "AES"

.field public static final bIS:Ljava/lang/String; = "mimikkouiaeskey2016"

.field private static final bLM:Ljava/lang/String; = "AES/CBC/PKCS5Padding"

.field private static final bLN:I = 0x10

.field public static final bLO:Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "UTF-8"

    .line 37
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/mimikko/common/utils/a;->bLO:Ljava/nio/charset/Charset;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static V([B)[B
    .locals 1

    const/4 v0, 0x1

    .line 40
    invoke-static {v0, p0}, Lcom/mimikko/common/utils/a;->f(I[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static W([B)[B
    .locals 1

    const/4 v0, 0x2

    .line 44
    invoke-static {v0, p0}, Lcom/mimikko/common/utils/a;->f(I[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/io/InputStream;Ljava/io/OutputStream;I)V
    .locals 0
    .param p0    # Ljava/io/InputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/io/OutputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-static {p0}, Lcom/mimikko/common/utils/a;->w(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 70
    invoke-static {p2, p0}, Lcom/mimikko/common/utils/a;->f(I[B)[B

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    :cond_0
    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 116
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 117
    :try_start_1
    invoke-static {v1}, Lcom/mimikko/common/utils/a;->v(Ljava/io/InputStream;)Ljavax/crypto/CipherInputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 118
    :try_start_2
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tmp/decrypt."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 120
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 121
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 124
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 125
    :try_start_3
    invoke-static {p1, p0}, Lcom/mimikko/common/utils/a;->d(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 127
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 132
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 133
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 134
    invoke-static {p0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-object p2

    :catchall_0
    move-exception p2

    move-object v0, p0

    move-object p0, p2

    goto :goto_2

    :catch_0
    move-exception p2

    move-object v5, p2

    move-object p2, p0

    move-object p0, v5

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    move-object p2, v0

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object p1, v0

    goto :goto_2

    :catch_2
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    goto :goto_1

    :catchall_3
    move-exception p0

    move-object p1, v0

    move-object v1, p1

    goto :goto_2

    :catch_3
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    move-object v1, p2

    .line 129
    :goto_1
    :try_start_4
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 132
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 133
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 134
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-object v0

    :catchall_4
    move-exception p0

    move-object v0, p2

    .line 132
    :goto_2
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 133
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 134
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 135
    throw p0
.end method

.method private static b(Ljava/io/InputStream;I)Ljavax/crypto/CipherInputStream;
    .locals 1

    .line 100
    invoke-static {p1}, Lcom/mimikko/common/utils/a;->jp(I)Ljavax/crypto/Cipher;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 104
    :cond_0
    new-instance v0, Ljavax/crypto/CipherInputStream;

    invoke-direct {v0, p0, p1}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V

    return-object v0
.end method

.method public static b(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .param p0    # Ljava/io/InputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/io/OutputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 77
    invoke-static {p0, p1, v0}, Lcom/mimikko/common/utils/a;->a(Ljava/io/InputStream;Ljava/io/OutputStream;I)V

    return-void
.end method

.method public static c(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .param p0    # Ljava/io/InputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/io/OutputStream;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 81
    invoke-static {p0, p1, v0}, Lcom/mimikko/common/utils/a;->a(Ljava/io/InputStream;Ljava/io/OutputStream;I)V

    return-void
.end method

.method public static d(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    .line 193
    new-array v0, v0, [B

    .line 195
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    .line 196
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static decrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x2

    .line 59
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-static {p0}, Lcom/mimikko/common/utils/a;->W([B)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 60
    array-length v0, p0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/mimikko/common/utils/a;->bLO:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static eE(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 49
    sget-object v0, Lcom/mimikko/common/utils/a;->bLO:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/mimikko/common/utils/a;->V([B)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 50
    array-length v0, p0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 53
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static f(I[B)[B
    .locals 2

    .line 139
    invoke-static {p0}, Lcom/mimikko/common/utils/a;->jp(I)Ljavax/crypto/Cipher;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 144
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 146
    invoke-virtual {p0}, Ljava/security/GeneralSecurityException;->printStackTrace()V

    const-string p1, "AESUtils"

    const-string v1, "cipherOperate"

    .line 147
    invoke-static {p1, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static jp(I)Ljavax/crypto/Cipher;
    .locals 6

    const/16 v0, 0x10

    .line 154
    :try_start_0
    new-array v1, v0, [B

    const-string v2, "mimikkouiaeskey2016"

    .line 155
    sget-object v3, Lcom/mimikko/common/utils/a;->bLO:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 156
    :goto_0
    array-length v5, v1

    if-ge v4, v5, :cond_1

    .line 157
    array-length v5, v2

    if-ge v4, v5, :cond_0

    .line 158
    aget-byte v5, v2, v4

    aput-byte v5, v1, v4

    goto :goto_1

    .line 160
    :cond_0
    aput-byte v3, v1, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const-string v2, "AES/CBC/PKCS5Padding"

    .line 163
    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    .line 164
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, v1, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 165
    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;

    new-array v0, v0, [B

    invoke-direct {v1, v0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    invoke-virtual {v2, p0, v3, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p0

    const-string v0, "AESUtils"

    const-string v1, "getCipher: "

    .line 168
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static u(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3

    .line 85
    invoke-static {p0}, Lcom/mimikko/common/utils/a;->v(Ljava/io/InputStream;)Ljavax/crypto/CipherInputStream;

    move-result-object p0

    .line 86
    invoke-static {p0}, Lcom/mimikko/common/utils/a;->w(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 87
    invoke-static {p0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    const/4 p0, 0x0

    if-nez v0, :cond_0

    return-object p0

    .line 92
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/String;

    sget-object v2, Lcom/mimikko/common/utils/a;->bLO:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    const-string v1, "AESUtils"

    const-string v2, "decryptStringFrom: "

    .line 94
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object p0
.end method

.method public static v(Ljava/io/InputStream;)Ljavax/crypto/CipherInputStream;
    .locals 1

    const/4 v0, 0x2

    .line 108
    invoke-static {p0, v0}, Lcom/mimikko/common/utils/a;->b(Ljava/io/InputStream;I)Ljavax/crypto/CipherInputStream;

    move-result-object p0

    return-object p0
.end method

.method private static w(Ljava/io/InputStream;)[B
    .locals 5

    const/4 v0, 0x0

    .line 177
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x1000

    .line 178
    :try_start_1
    new-array v2, v2, [B

    .line 180
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    .line 181
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 183
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 187
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v1, v0

    goto :goto_3

    :catch_1
    move-exception p0

    move-object v1, v0

    :goto_1
    :try_start_2
    const-string v2, "AESUtils"

    const-string v3, "getByteArrayFrom: "

    .line 185
    invoke-static {v2, v3, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 187
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    move-object p0, v0

    :goto_2
    return-object p0

    :catchall_1
    move-exception p0

    :goto_3
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 188
    throw p0
.end method
