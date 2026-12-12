.class public Lcom/pingplusplus/android/crypto/CryptoUtils;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aesDecrypt(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/pingplusplus/android/crypto/b;->a(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/a;->a([B[B)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static aesEncrypt(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 0

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/a;->a([BLjava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/b;->a([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decryptData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "key"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->rsaDecrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/pingplusplus/android/crypto/Crypt;

    invoke-direct {v0}, Lcom/pingplusplus/android/crypto/Crypt;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0x20

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/pingplusplus/android/crypto/Crypt;->encryptData(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/pingplusplus/android/crypto/CryptoUtils;->aesDecrypt(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static decryptData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    new-instance v0, Lcom/pingplusplus/android/crypto/Crypt;

    invoke-direct {v0}, Lcom/pingplusplus/android/crypto/Crypt;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/pingplusplus/android/crypto/Crypt;->encryptData(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p2, p0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->aesDecrypt(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static encryptData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    new-instance v2, Lcom/pingplusplus/android/crypto/Crypt;

    invoke-direct {v2}, Lcom/pingplusplus/android/crypto/Crypt;-><init>()V

    invoke-virtual {v2, v1, v0}, Lcom/pingplusplus/android/crypto/Crypt;->encryptData(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {p0, v3}, Lcom/pingplusplus/android/crypto/CryptoUtils;->aesEncrypt(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Lcom/pingplusplus/android/crypto/Crypt;->encryptKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "data"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "key"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "version"

    const-string p1, "PE_v2"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static encryptData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    new-instance v0, Lcom/pingplusplus/android/crypto/Crypt;

    invoke-direct {v0}, Lcom/pingplusplus/android/crypto/Crypt;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/pingplusplus/android/crypto/Crypt;->encryptData(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p2, p0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->aesEncrypt(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getAesKey()[B
    .locals 3

    const/16 v0, 0x20

    invoke-static {v0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/pingplusplus/android/crypto/CryptoUtils;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/pingplusplus/android/crypto/Crypt;

    invoke-direct {v2}, Lcom/pingplusplus/android/crypto/Crypt;-><init>()V

    invoke-virtual {v2, v1, v0}, Lcom/pingplusplus/android/crypto/Crypt;->encryptData(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method public static getRandomString(I)Ljava/lang/String;
    .locals 5

    const-string v0, "abcdefghijklmnopqrstuvwxyz0123456789"

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p0, :cond_0

    const/16 v4, 0x24

    invoke-virtual {v1, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hashPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)[B
    .locals 1

    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-direct {v0, p1, p2, p3, p4}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    invoke-static {p0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-interface {p0}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object p0

    return-object p0
.end method

.method public static rsaDecrypt(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/c;->a(Ljava/io/InputStream;)Ljava/security/PublicKey;

    move-result-object p0

    invoke-static {p1}, Lcom/pingplusplus/android/crypto/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/c;->a([BLjava/security/PublicKey;)[B

    move-result-object p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    return-object p1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "public or data is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static rsaDecrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/c;->a(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object p0

    invoke-static {p1}, Lcom/pingplusplus/android/crypto/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/c;->a([BLjava/security/PublicKey;)[B

    move-result-object p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    return-object p1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "public or data is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static rsaEncrypt(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/c;->a(Ljava/io/InputStream;)Ljava/security/PublicKey;

    move-result-object p0

    const-string v0, "utf-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/c;->b([BLjava/security/PublicKey;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/b;->a([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "public or data is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static rsaEncrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/c;->a(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object p0

    const-string v0, "utf-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, p0}, Lcom/pingplusplus/android/crypto/c;->b([BLjava/security/PublicKey;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/pingplusplus/android/crypto/b;->a([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "public or data is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
