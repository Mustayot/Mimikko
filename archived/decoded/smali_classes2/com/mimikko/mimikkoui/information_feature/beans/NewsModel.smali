.class public final Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;
.super Ljava/lang/Object;
.source "NewsModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;
    }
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
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001:\u0001\u0013B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\"\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0006\"\u0004\u0008\u0012\u0010\u0008\u00a8\u0006\u0014"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;",
        "",
        "()V",
        "page",
        "",
        "getPage",
        "()I",
        "setPage",
        "(I)V",
        "rows",
        "",
        "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
        "getRows",
        "()Ljava/util/List;",
        "setRows",
        "(Ljava/util/List;)V",
        "total",
        "getTotal",
        "setTotal",
        "NewsItemModel",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private page:I

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getPage()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->page:I

    return v0
.end method

.method public final getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->rows:Ljava/util/List;

    return-object v0
.end method

.method public final getTotal()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->total:I

    return v0
.end method

.method public final setPage(I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->page:I

    return-void
.end method

.method public final setRows(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;",
            ">;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->rows:Ljava/util/List;

    return-void
.end method

.method public final setTotal(I)V
    .locals 0

    .line 13
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel;->total:I

    return-void
.end method
