.class public final Lcom/mimikko/mimikkoui/share_feature/ShareActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "ShareActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/share_feature/ShareActivity$Companion;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/share/main"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 /2\u00020\u00012\u00020\u0002:\u0001/B\u0005\u00a2\u0006\u0002\u0010\u0003J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 J\u0006\u0010!\u001a\u00020\u001eJ\"\u0010\"\u001a\u00020\u001e2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\u0008\u0010&\u001a\u0004\u0018\u00010\'H\u0014J\u0012\u0010(\u001a\u00020\u001e2\u0008\u0010)\u001a\u0004\u0018\u00010*H\u0016J\u0012\u0010+\u001a\u00020\u001e2\u0008\u0010,\u001a\u0004\u0018\u00010-H\u0014J\u0008\u0010.\u001a\u00020\u001eH\u0014R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u0014\u0010\n\u001a\u0004\u0018\u00010\u000b8\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001b\u0010\u0014\u001a\u00020\u00158FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0018\u0010\u0019\u001a\u0004\u0008\u0016\u0010\u0017R\u0014\u0010\u001a\u001a\u0004\u0018\u00010\u000b8\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0004\u0018\u00010\u001c8\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00060"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/share_feature/ShareActivity;",
        "Landroid/support/v7/app/AppCompatActivity;",
        "Landroid/view/View$OnClickListener;",
        "()V",
        "file",
        "Ljava/io/File;",
        "getFile",
        "()Ljava/io/File;",
        "setFile",
        "(Ljava/io/File;)V",
        "imagePath",
        "",
        "isImagePath",
        "",
        "isSina",
        "mInShareProgress",
        "getMInShareProgress",
        "()Z",
        "setMInShareProgress",
        "(Z)V",
        "mShareMessage",
        "Landroid/widget/TextView;",
        "getMShareMessage",
        "()Landroid/widget/TextView;",
        "mShareMessage$delegate",
        "Lkotlin/Lazy;",
        "message",
        "shareInfo",
        "Lcom/mimikko/common/bean/ShareInfo;",
        "doShareInfo",
        "",
        "media",
        "Lcom/umeng/socialize/bean/SHARE_MEDIA;",
        "failShare",
        "onActivityResult",
        "requestCode",
        "",
        "resultCode",
        "data",
        "Landroid/content/Intent;",
        "onClick",
        "v",
        "Landroid/view/View;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onStart",
        "Companion",
        "share_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/k;

.field public static final Companion:Lcom/mimikko/mimikkoui/share_feature/ShareActivity$Companion;

.field public static final TAG:Ljava/lang/String; = "ShareActivity"
    .annotation build Ldef/cka;
    .end annotation
.end field


# instance fields
.field private file:Ljava/io/File;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field public imagePath:Ljava/lang/String;
    .annotation build Ldef/bwx;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .annotation build Ldef/fc;
    .end annotation
.end field

.field private isImagePath:Z

.field private isSina:Z

.field private mInShareProgress:Z

.field private final mShareMessage$delegate:Lkotlin/l;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public message:Ljava/lang/String;
    .annotation build Ldef/bwx;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .annotation build Ldef/fc;
    .end annotation
.end field

.field public shareInfo:Lcom/mimikko/common/bean/ShareInfo;
    .annotation build Ldef/bwx;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/reflect/k;

    new-instance v1, Ldef/can;

    const-class v2, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-static {v2}, Ldef/car;->aG(Ljava/lang/Class;)Lkotlin/reflect/c;

    move-result-object v2

    const-string v3, "mShareMessage"

    const-string v4, "getMShareMessage()Landroid/widget/TextView;"

    invoke-direct {v1, v2, v3, v4}, Ldef/can;-><init>(Lkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Ldef/car;->a(Ldef/cam;)Lkotlin/reflect/m;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/k;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    new-instance v0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$Companion;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->Companion:Lcom/mimikko/mimikkoui/share_feature/ShareActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 42
    new-instance v0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$mShareMessage$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$mShareMessage$2;-><init>(Lcom/mimikko/mimikkoui/share_feature/ShareActivity;)V

    check-cast v0, Ldef/bxo;

    invoke-static {v0}, Lkotlin/m;->a(Ldef/bxo;)Lkotlin/l;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->mShareMessage$delegate:Lkotlin/l;

    return-void
.end method


# virtual methods
.method public final doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 7
    .param p1    # Lcom/umeng/socialize/bean/SHARE_MEDIA;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "media"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isImagePath:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-nez v0, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->failShare()V

    return-void

    .line 109
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->mInShareProgress:Z

    if-eqz v0, :cond_1

    const-string p1, "ShareActivity"

    const-string v0, "doShareInfo in ShareProcess"

    .line 110
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 113
    :cond_1
    new-instance v0, Ldef/caq$h;

    invoke-direct {v0}, Ldef/caq$h;-><init>()V

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Lcom/umeng/socialize/media/UMWeb;

    iput-object v2, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 114
    new-instance v2, Ldef/caq$h;

    invoke-direct {v2}, Ldef/caq$h;-><init>()V

    move-object v3, v1

    check-cast v3, Lcom/umeng/socialize/media/UMImage;

    iput-object v3, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 116
    sget-object v3, Lcom/umeng/socialize/bean/SHARE_MEDIA;->SINA:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    const/4 v4, 0x1

    if-ne p1, v3, :cond_5

    .line 117
    iput-boolean v4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isSina:Z

    .line 119
    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isImagePath:Z

    if-eqz v3, :cond_14

    .line 120
    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    if-nez v3, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 124
    :cond_3
    new-instance v3, Lcom/umeng/socialize/media/UMImage;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    invoke-direct {v3, v4, v5}, Lcom/umeng/socialize/media/UMImage;-><init>(Landroid/content/Context;Ljava/io/File;)V

    iput-object v3, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 125
    iget-object v3, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v3, Lcom/umeng/socialize/media/UMImage;

    iget-object v4, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v4, Lcom/umeng/socialize/media/UMImage;

    invoke-virtual {v3, v4}, Lcom/umeng/socialize/media/UMImage;->setThumb(Lcom/umeng/socialize/media/UMImage;)V

    goto/16 :goto_9

    .line 121
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->failShare()V

    return-void

    .line 127
    :cond_5
    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isImagePath:Z

    if-nez v3, :cond_11

    .line 128
    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v3, :cond_10

    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/mimikko/common/bean/ShareInfo;->XE()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_6
    move-object v3, v1

    :goto_1
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_8

    .line 132
    :cond_7
    new-instance v3, Lcom/umeng/socialize/media/UMWeb;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/mimikko/common/bean/ShareInfo;->XE()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_8
    move-object v5, v1

    :goto_2
    invoke-direct {v3, v5}, Lcom/umeng/socialize/media/UMWeb;-><init>(Ljava/lang/String;)V

    .line 133
    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Lcom/mimikko/common/bean/ShareInfo;->getTitle()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_9
    move-object v5, v1

    :goto_3
    invoke-virtual {v3, v5}, Lcom/umeng/socialize/media/UMWeb;->setTitle(Ljava/lang/String;)V

    .line 134
    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Lcom/mimikko/common/bean/ShareInfo;->getDescription()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_a
    move-object v5, v1

    :goto_4
    invoke-virtual {v3, v5}, Lcom/umeng/socialize/media/UMWeb;->setDescription(Ljava/lang/String;)V

    .line 137
    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v5, :cond_f

    .line 136
    iget-object v6, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lcom/mimikko/common/bean/ShareInfo;->XD()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_b
    move-object v6, v1

    :goto_5
    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_d

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_c

    goto :goto_6

    :cond_c
    const/4 v4, 0x0

    :cond_d
    :goto_6
    if-nez v4, :cond_e

    goto :goto_7

    :cond_e
    move-object v5, v1

    :goto_7
    if-eqz v5, :cond_f

    .line 138
    new-instance v4, Lcom/umeng/socialize/media/UMImage;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v5}, Lcom/mimikko/common/bean/ShareInfo;->XD()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v6, v5}, Lcom/umeng/socialize/media/UMImage;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/umeng/socialize/media/UMWeb;->setThumb(Lcom/umeng/socialize/media/UMImage;)V

    .line 132
    :cond_f
    iput-object v3, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    goto :goto_9

    .line 129
    :cond_10
    :goto_8
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->failShare()V

    return-void

    .line 142
    :cond_11
    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    if-eqz v3, :cond_1a

    iget-object v3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    if-nez v3, :cond_12

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_12
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_13

    goto/16 :goto_d

    .line 146
    :cond_13
    new-instance v3, Lcom/umeng/socialize/media/UMImage;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    invoke-direct {v3, v4, v5}, Lcom/umeng/socialize/media/UMImage;-><init>(Landroid/content/Context;Ljava/io/File;)V

    iput-object v3, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    .line 147
    iget-object v3, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v3, Lcom/umeng/socialize/media/UMImage;

    iget-object v4, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v4, Lcom/umeng/socialize/media/UMImage;

    invoke-virtual {v3, v4}, Lcom/umeng/socialize/media/UMImage;->setThumb(Lcom/umeng/socialize/media/UMImage;)V

    .line 150
    :cond_14
    :goto_9
    new-instance v3, Lcom/umeng/socialize/ShareAction;

    move-object v4, p0

    check-cast v4, Landroid/app/Activity;

    invoke-direct {v3, v4}, Lcom/umeng/socialize/ShareAction;-><init>(Landroid/app/Activity;)V

    .line 151
    invoke-virtual {v3, p1}, Lcom/umeng/socialize/ShareAction;->setPlatform(Lcom/umeng/socialize/bean/SHARE_MEDIA;)Lcom/umeng/socialize/ShareAction;

    .line 153
    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isImagePath:Z

    if-eqz v4, :cond_15

    iget-object v1, v2, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v1, Lcom/umeng/socialize/media/UMImage;

    invoke-virtual {v3, v1}, Lcom/umeng/socialize/ShareAction;->withMedia(Lcom/umeng/socialize/media/UMImage;)Lcom/umeng/socialize/ShareAction;

    goto :goto_c

    .line 154
    :cond_15
    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isSina:Z

    if-eqz v4, :cond_19

    .line 156
    iget-object v4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v4, :cond_16

    invoke-virtual {v4}, Lcom/mimikko/common/bean/ShareInfo;->getDescription()Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    :cond_16
    move-object v4, v1

    :goto_a
    iget-object v5, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v5, :cond_17

    invoke-virtual {v5}, Lcom/mimikko/common/bean/ShareInfo;->XE()Ljava/lang/String;

    move-result-object v5

    goto :goto_b

    :cond_17
    move-object v5, v1

    :goto_b
    invoke-static {v4, v5}, Ldef/bzs;->h(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/umeng/socialize/ShareAction;->withText(Ljava/lang/String;)Lcom/umeng/socialize/ShareAction;

    .line 158
    new-instance v4, Lcom/umeng/socialize/media/UMImage;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v6, :cond_18

    invoke-virtual {v6}, Lcom/mimikko/common/bean/ShareInfo;->XD()Ljava/lang/String;

    move-result-object v1

    :cond_18
    invoke-direct {v4, v5, v1}, Lcom/umeng/socialize/media/UMImage;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/umeng/socialize/ShareAction;->withMedia(Lcom/umeng/socialize/media/UMImage;)Lcom/umeng/socialize/ShareAction;

    goto :goto_c

    .line 160
    :cond_19
    iget-object v1, v0, Ldef/caq$h;->element:Ljava/lang/Object;

    check-cast v1, Lcom/umeng/socialize/media/UMWeb;

    invoke-virtual {v3, v1}, Lcom/umeng/socialize/ShareAction;->withMedia(Lcom/umeng/socialize/media/UMWeb;)Lcom/umeng/socialize/ShareAction;

    .line 162
    :goto_c
    new-instance v1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;

    invoke-direct {v1, p0, p1, v2, v0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;-><init>(Lcom/mimikko/mimikkoui/share_feature/ShareActivity;Lcom/umeng/socialize/bean/SHARE_MEDIA;Ldef/caq$h;Ldef/caq$h;)V

    check-cast v1, Lcom/umeng/socialize/UMShareListener;

    invoke-virtual {v3, v1}, Lcom/umeng/socialize/ShareAction;->setCallback(Lcom/umeng/socialize/UMShareListener;)Lcom/umeng/socialize/ShareAction;

    .line 197
    invoke-virtual {v3}, Lcom/umeng/socialize/ShareAction;->share()V

    return-void

    .line 143
    :cond_1a
    :goto_d
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->failShare()V

    return-void
.end method

.method public final failShare()V
    .locals 2

    .line 100
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/share_feature/R$string;->share_failed:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->finish()V

    return-void
.end method

.method public final getFile()Ljava/io/File;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    return-object v0
.end method

.method public final getMInShareProgress()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->mInShareProgress:Z

    return v0
.end method

.method public final getMShareMessage()Landroid/widget/TextView;
    .locals 3
    .annotation build Ldef/cka;
    .end annotation

    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->mShareMessage$delegate:Lkotlin/l;

    sget-object v1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->$$delegatedProperties:[Lkotlin/reflect/k;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/l;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p3    # Landroid/content/Intent;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 201
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 202
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/socialize/UMShareAPI;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    if-nez p1, :cond_0

    .line 80
    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 81
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->qq:I

    if-ne p1, v0, :cond_1

    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QQ:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 82
    :cond_1
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->qzone:I

    if-ne p1, v0, :cond_2

    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QZONE:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 83
    :cond_2
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->weixin:I

    if-ne p1, v0, :cond_3

    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 84
    :cond_3
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->friend_circle:I

    if-ne p1, v0, :cond_4

    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN_CIRCLE:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 85
    :cond_4
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->weibo:I

    if-ne p1, v0, :cond_5

    sget-object p1, Lcom/umeng/socialize/bean/SHARE_MEDIA;->SINA:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 86
    :cond_5
    sget v0, Lcom/mimikko/mimikkoui/share_feature/R$id;->share_cancel:I

    if-ne p1, v0, :cond_6

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->finish()V

    :cond_6
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 52
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$layout;->activity_share:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setContentView(I)V

    const/4 p1, 0x1

    .line 54
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setFinishOnTouchOutside(Z)V

    .line 55
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const-string v0, "ShareActivity"

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate imagePath="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", shareInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    invoke-static {v0}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->isImagePath:Z

    .line 59
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    goto :goto_1

    .line 61
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/mimikko/common/bean/ShareInfo;

    invoke-direct {p1}, Lcom/mimikko/common/bean/ShareInfo;-><init>()V

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/mimikko/common/bean/ShareInfo;->ev(Ljava/lang/String;)V

    .line 61
    :goto_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    .line 65
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->message:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 66
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getMShareMessage()Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 68
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getMShareMessage()Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 69
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getMShareMessage()Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->message:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    :goto_2
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->qq:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->qzone:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->weixin:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->friend_circle:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->weibo:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    sget p1, Lcom/mimikko/mimikkoui/share_feature/R$id;->share_cancel:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 92
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStart()V

    .line 93
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const-string v1, "window"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/share_feature/R$dimen;->sf_dialog_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 95
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 96
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const-string v2, "window"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public final setFile(Ljava/io/File;)V
    .locals 0
    .param p1    # Ljava/io/File;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 40
    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->file:Ljava/io/File;

    return-void
.end method

.method public final setMInShareProgress(Z)V
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->mInShareProgress:Z

    return-void
.end method
