.class public Ldef/blv;
.super Ljava/lang/Object;
.source "OAuthUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/mimikko/user/enums/AuthType;)Lcom/umeng/socialize/bean/SHARE_MEDIA;
    .locals 1

    .line 23
    sget-object v0, Ldef/blv$1;->dvu:[I

    invoke-virtual {p0}, Lcom/mimikko/user/enums/AuthType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 27
    :pswitch_0
    sget-object p0, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    return-object p0

    .line 25
    :pswitch_1
    sget-object p0, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QQ:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static e(Lcom/umeng/socialize/bean/SHARE_MEDIA;)Lcom/mimikko/user/enums/AuthType;
    .locals 1

    .line 12
    sget-object v0, Ldef/blv$1;->dvt:[I

    invoke-virtual {p0}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 16
    :pswitch_0
    sget-object p0, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    return-object p0

    .line 14
    :pswitch_1
    sget-object p0, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
