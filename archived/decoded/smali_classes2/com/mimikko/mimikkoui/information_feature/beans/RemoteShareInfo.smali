.class public final Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;
.super Ljava/lang/Object;
.source "RemoteShareInfo.kt"


# annotations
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
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001c\u0010\u000c\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0006\"\u0004\u0008\u000e\u0010\u0008R\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008R\u001a\u0010\u0012\u001a\u00020\u0013X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017\u00a8\u0006\u0018"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;",
        "",
        "()V",
        "description",
        "",
        "getDescription",
        "()Ljava/lang/String;",
        "setDescription",
        "(Ljava/lang/String;)V",
        "id",
        "getId",
        "setId",
        "pictureUrl",
        "getPictureUrl",
        "setPictureUrl",
        "title",
        "getTitle",
        "setTitle",
        "type",
        "",
        "getType",
        "()I",
        "setType",
        "(I)V",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private description:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private pictureUrl:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDescription()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getPictureUrl()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 18
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->pictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 16
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getType()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->type:I

    return v0
.end method

.method public final setDescription(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 17
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->description:Ljava/lang/String;

    return-void
.end method

.method public final setId(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 20
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->id:Ljava/lang/String;

    return-void
.end method

.method public final setPictureUrl(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 18
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->pictureUrl:Ljava/lang/String;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 16
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public final setType(I)V
    .locals 0

    .line 19
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;->type:I

    return-void
.end method
