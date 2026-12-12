.class public Lcom/mimikko/user/theme/a;
.super Ljava/lang/Object;
.source "ThemeUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/theme/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ThemeUtils"

.field private static final dvd:I = 0xc8

.field private static final dve:I = 0x4c

.field public static final dvk:Ljava/lang/String; = "key_theme_version"

.field public static final dvl:Ljava/lang/String; = "key_theme_info"

.field public static final dvm:I = 0x1

.field private static final dvn:Ljava/lang/String; = "http://temp.mimikko.cn"

.field private static final dvo:Ljava/lang/String; = "mimikko-temp"

.field private static final dvp:Ljava/lang/String; = "image/theme/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;Ljava/lang/String;)Lio/reactivex/Observable;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ThemeUtils"

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " upload oss image url success : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v3

    .line 177
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v4

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v5

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v6

    move-object v2, p0

    move-object v7, p2

    .line 176
    invoke-interface/range {v2 .. v7}, Ldef/blo;->c(IIIILjava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;Lcom/mimikko/common/bean/d;)Lio/reactivex/Observable;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ThemeUtils"

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " oss auth url :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p3}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/user/beans/OSSBean;

    .line 150
    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getStatusCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 155
    new-instance v0, Lcom/alibaba/sdk/android/oss/common/auth/OSSStsTokenCredentialProvider;

    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getAccessKeyId()Ljava/lang/String;

    move-result-object v1

    .line 156
    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getAccessKeySecret()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getSecurityToekn()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v0, v1, v2, p3}, Lcom/alibaba/sdk/android/oss/common/auth/OSSStsTokenCredentialProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    new-instance p3, Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;

    const-string v1, "mimikko-temp"

    .line 159
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, v1, p0, p1}, Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    new-instance p1, Lcom/alibaba/sdk/android/oss/OSSClient;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v1, "http://temp.mimikko.cn"

    invoke-direct {p1, p2, v1, v0}, Lcom/alibaba/sdk/android/oss/OSSClient;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/sdk/android/oss/common/auth/OSSCredentialProvider;)V

    .line 163
    :try_start_0
    invoke-interface {p1, p3}, Lcom/alibaba/sdk/android/oss/OSS;->putObject(Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;)Lcom/alibaba/sdk/android/oss/model/PutObjectResult;

    move-result-object p2

    const-string p3, "ThemeUtils"

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " result  = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/oss/model/PutObjectResult;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/alibaba/sdk/android/oss/ClientException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/alibaba/sdk/android/oss/ServiceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 169
    invoke-virtual {p2}, Lcom/alibaba/sdk/android/oss/ServiceException;->printStackTrace()V

    const-string p3, "ThemeUtils"

    const-string v0, " uploadThemeInfo ServiceException : "

    .line 170
    invoke-static {p3, v0, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p2

    .line 166
    invoke-virtual {p2}, Lcom/alibaba/sdk/android/oss/ClientException;->printStackTrace()V

    const-string p3, "ThemeUtils"

    const-string v0, " uploadThemeInfo ClientException : "

    .line 167
    invoke-static {p3, v0, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const-string p2, "mimikko-temp"

    .line 172
    invoke-interface {p1, p2, p0}, Lcom/alibaba/sdk/android/oss/OSS;->presignPublicObjectURL(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 151
    :cond_0
    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getErrorCode()I

    move-result p0

    .line 152
    invoke-virtual {p3}, Lcom/mimikko/user/beans/OSSBean;->getErrorMessgae()Ljava/lang/String;

    move-result-object p1

    .line 153
    new-instance p2, Lcom/alibaba/sdk/android/oss/ClientException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ErrorCode: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "| ErrorMessage: "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/alibaba/sdk/android/oss/ClientException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;)V
    .locals 8

    const-string v0, "ThemeUtils"

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyTheme: ThemeInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v0

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v0, v1, :cond_0

    .line 118
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/bja;->gz(Landroid/content/Context;)V

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v0

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v0, v1, :cond_1

    .line 120
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v4

    .line 121
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v5

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v6

    .line 122
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object v7

    move-object v3, p0

    .line 120
    invoke-virtual/range {v2 .. v7}, Ldef/bja;->a(Landroid/content/Context;IIILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Lcom/mimikko/user/theme/a$a;)V
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/user/theme/ThemeInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/user/theme/a$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 129
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 132
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v0

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 133
    :goto_0
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v1

    const-class v2, Ldef/blo;

    invoke-virtual {v1, v2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/blo;

    .line 135
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v3

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v4

    .line 136
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v5

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v6

    const/4 v7, 0x0

    move-object v2, v1

    .line 135
    invoke-interface/range {v2 .. v7}, Ldef/blo;->c(IIIILjava/lang/String;)Lio/reactivex/Observable;

    move-result-object v2

    if-eqz v0, :cond_2

    .line 138
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bja;->gD(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 139
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "."

    .line 141
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 142
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "image/theme/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ThemeUtils"

    .line 143
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " in uploadThemeInfo fileName : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " suffix : "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " uploadFileName : "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " filePath = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-static {v5, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-interface {v1}, Ldef/blo;->aCL()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;

    invoke-direct {v3, v4, v2, p0}, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;-><init>(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;)V

    .line 147
    invoke-virtual {v0, v3}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v2, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;

    invoke-direct {v2, v1, p1}, Lcom/mimikko/user/theme/-$$Lambda$a$y0mXebdnx08QVsJ9AYmyoWXiXRg;-><init>(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;)V

    .line 174
    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v2

    .line 181
    :cond_2
    new-instance p1, Lcom/mimikko/user/theme/a$1;

    invoke-direct {p1, p2}, Lcom/mimikko/user/theme/a$1;-><init>(Lcom/mimikko/user/theme/a$a;)V

    .line 195
    instance-of p2, p0, Ldef/bnt;

    if-eqz p2, :cond_3

    .line 196
    check-cast p0, Ldef/bnt;

    invoke-interface {p0}, Ldef/bnt;->agL()Ldef/bnu;

    move-result-object p0

    invoke-static {v2, p1, p0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    goto :goto_1

    .line 198
    :cond_3
    invoke-static {v2, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :goto_1
    return-void
.end method

.method public static ap(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 72
    invoke-static {p0}, Ldef/bjo;->gN(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_theme_info"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static hh(Landroid/content/Context;)I
    .locals 2

    .line 60
    invoke-static {p0}, Ldef/bjo;->gN(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_theme_version"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static hi(Landroid/content/Context;)V
    .locals 2

    .line 64
    invoke-static {p0}, Ldef/bjo;->gN(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_theme_version"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static hj(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 68
    invoke-static {p0}, Ldef/bjo;->gN(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_theme_info"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hk(Landroid/content/Context;)V
    .locals 5

    const-string v0, "ThemeUtils"

    const-string v1, " checkAndUpdataTheme ..."

    .line 76
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-static {p0}, Lcom/mimikko/user/theme/a;->hh(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2

    .line 79
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCY()Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "ThemeUtils"

    const-string v0, " localThemeInfo is null ..."

    .line 81
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "ThemeUtils"

    .line 84
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " checkAndUpdataTheme localThemeInfo : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-static {p0}, Lcom/mimikko/user/theme/a;->hl(Landroid/content/Context;)Lcom/mimikko/user/theme/ThemeInfo;

    move-result-object v1

    .line 86
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinType()I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_1

    .line 87
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 88
    sget-object v2, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    iget v2, v2, Lcom/mimikko/user/enums/ThemeType;->id:I

    invoke-virtual {v1, v2}, Lcom/mimikko/user/theme/ThemeInfo;->pr(I)V

    .line 90
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinAlpha()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/user/theme/ThemeInfo;->setAlpha(I)V

    .line 91
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinFuzzy()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/user/theme/ThemeInfo;->ps(I)V

    .line 92
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mimikko/user/theme/ThemeInfo;->pt(I)V

    .line 93
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mimikko/user/theme/ThemeInfo;->setImageUrl(Ljava/lang/String;)V

    .line 94
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, v1}, Ldef/bma;->a(Lcom/mimikko/user/theme/ThemeInfo;)Z

    .line 95
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avf()V

    goto :goto_0

    :cond_2
    const-string v2, "ThemeUtils"

    .line 97
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " in checkAndUpdataTheme sp theme version is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " current version is "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    :goto_0
    invoke-static {p0}, Lcom/mimikko/user/theme/a;->hi(Landroid/content/Context;)V

    return-void
.end method

.method public static hl(Landroid/content/Context;)Lcom/mimikko/user/theme/ThemeInfo;
    .locals 2

    .line 106
    new-instance v0, Lcom/mimikko/user/theme/ThemeInfo;

    invoke-direct {v0}, Lcom/mimikko/user/theme/ThemeInfo;-><init>()V

    .line 107
    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/theme/ThemeInfo;->pr(I)V

    .line 108
    sget v1, Lcom/mimikko/user/b$f;->colorPrimary:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/mimikko/user/theme/ThemeInfo;->pt(I)V

    const/16 p0, 0x4c

    .line 109
    invoke-virtual {v0, p0}, Lcom/mimikko/user/theme/ThemeInfo;->setAlpha(I)V

    const/16 p0, 0xc8

    .line 110
    invoke-virtual {v0, p0}, Lcom/mimikko/user/theme/ThemeInfo;->ps(I)V

    return-object v0
.end method

.method public static synthetic lambda$i-Tq6Q71GTaEscbCTfvcRxEwTkk(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;Lcom/mimikko/common/bean/d;)Lio/reactivex/Observable;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/user/theme/a;->a(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;Lcom/mimikko/common/bean/d;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$y0mXebdnx08QVsJ9AYmyoWXiXRg(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;Ljava/lang/String;)Lio/reactivex/Observable;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/user/theme/a;->a(Ldef/blo;Lcom/mimikko/user/theme/ThemeInfo;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method
