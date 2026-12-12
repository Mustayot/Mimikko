.class public Ldef/bkw;
.super Ljava/lang/Object;
.source "ServantLive2dHelper.java"

# interfaces
.implements Ldef/aua;


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantLive2dHelper"


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bkw;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public D(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 0

    .line 37
    invoke-static {p1}, Lcom/mimikko/common/utils/a;->v(Ljava/io/InputStream;)Ljavax/crypto/CipherInputStream;

    move-result-object p1

    return-object p1
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 42
    invoke-static {p1, p2, p3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->c(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public d(Landroid/content/Context;J)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    invoke-static {p1, p2, p3}, Lcom/mimikko/servant/utils/g;->d(Landroid/content/Context;J)V

    return-void
.end method

.method public eQ(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "ServantLive2dHelper"

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDefaultModelFile: key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x22ef19b9

    if-eq v0, v1, :cond_2

    const v1, 0x633fb29

    if-eq v0, v1, :cond_1

    const v1, 0x7723fdda

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "hit_areas"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "model"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    goto :goto_1

    :cond_2
    const-string v0, "physics"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    return-object v0

    :pswitch_0
    const-string p1, "ServantLive2dHelper"

    const-string v1, "can not found mode file"

    .line 59
    invoke-static {p1, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_1
    const-string p1, "assets://servants/servant_model.hitarea.json"

    return-object p1

    :pswitch_2
    const-string p1, "assets://servants/servant_model.physics.json"

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public eR(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAppContext()Landroid/content/Context;
    .locals 1

    .line 32
    iget-object v0, p0, Ldef/bkw;->mContext:Landroid/content/Context;

    return-object v0
.end method
