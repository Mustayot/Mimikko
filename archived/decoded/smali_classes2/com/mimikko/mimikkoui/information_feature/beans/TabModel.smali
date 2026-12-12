.class public Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;
.super Ljava/lang/Object;
.source "TabModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;
    }
.end annotation


# instance fields
.field private page:I

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;"
        }
    .end annotation
.end field

.field private total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPage()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->page:I

    return v0
.end method

.method public getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->rows:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->total:I

    return v0
.end method

.method public setPage(I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->page:I

    return-void
.end method

.method public setRows(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;)V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->rows:Ljava/util/List;

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;->total:I

    return-void
.end method
