.class synthetic Ldef/blv$1;
.super Ljava/lang/Object;
.source "OAuthUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/blv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dvt:[I

.field static final synthetic dvu:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 23
    invoke-static {}, Lcom/mimikko/user/enums/AuthType;->values()[Lcom/mimikko/user/enums/AuthType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ldef/blv$1;->dvu:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Ldef/blv$1;->dvu:[I

    sget-object v2, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v2}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Ldef/blv$1;->dvu:[I

    sget-object v3, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v3}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    .line 12
    :catch_1
    invoke-static {}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->values()[Lcom/umeng/socialize/bean/SHARE_MEDIA;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Ldef/blv$1;->dvt:[I

    :try_start_2
    sget-object v2, Ldef/blv$1;->dvt:[I

    sget-object v3, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QQ:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {v3}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Ldef/blv$1;->dvt:[I

    sget-object v2, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {v2}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
