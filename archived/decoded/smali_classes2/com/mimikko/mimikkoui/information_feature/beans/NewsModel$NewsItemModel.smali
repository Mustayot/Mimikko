.class public final Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;
.super Ljava/lang/Object;
.source "NewsModel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NewsItemModel"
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
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0018\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u001b\u001a\u00020\u0004H\u0016R \u0010\u0003\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R \u0010\t\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R \u0010\u000c\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0006\"\u0004\u0008\u000e\u0010\u0008R \u0010\u000f\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008R \u0010\u0012\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0006\"\u0004\u0008\u0014\u0010\u0008R \u0010\u0015\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0006\"\u0004\u0008\u0017\u0010\u0008R \u0010\u0018\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u0006\"\u0004\u0008\u001a\u0010\u0008\u00a8\u0006\u001c"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        "",
        "()V",
        "coverUrl",
        "",
        "getCoverUrl",
        "()Ljava/lang/String;",
        "setCoverUrl",
        "(Ljava/lang/String;)V",
        "description",
        "getDescription",
        "setDescription",
        "newsId",
        "getNewsId",
        "setNewsId",
        "newsTypeId",
        "getNewsTypeId",
        "setNewsTypeId",
        "publisDate",
        "getPublisDate",
        "setPublisDate",
        "summary",
        "getSummary",
        "setSummary",
        "title",
        "getTitle",
        "setTitle",
        "toString",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private coverUrl:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "Url"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private newsId:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "NewsId"
    .end annotation
.end field

.field private newsTypeId:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "NewsTypeId"
    .end annotation
.end field

.field private publisDate:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "PublishDate"
    .end annotation
.end field

.field private summary:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "Summary"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation

    .annotation runtime Ldef/zt;
        value = "Title"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCoverUrl()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getNewsId()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsId:Ljava/lang/String;

    return-object v0
.end method

.method public final getNewsTypeId()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public final getPublisDate()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->publisDate:Ljava/lang/String;

    return-object v0
.end method

.method public final getSummary()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->summary:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 23
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final setCoverUrl(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->coverUrl:Ljava/lang/String;

    return-void
.end method

.method public final setDescription(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 25
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->description:Ljava/lang/String;

    return-void
.end method

.method public final setNewsId(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 19
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsId:Ljava/lang/String;

    return-void
.end method

.method public final setNewsTypeId(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 21
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsTypeId:Ljava/lang/String;

    return-void
.end method

.method public final setPublisDate(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 27
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->publisDate:Ljava/lang/String;

    return-void
.end method

.method public final setSummary(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 31
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->summary:Ljava/lang/String;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NewsItemModel(newsId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", newsTypeId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->newsTypeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", publisDate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->publisDate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", coverUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->coverUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", summary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->summary:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
