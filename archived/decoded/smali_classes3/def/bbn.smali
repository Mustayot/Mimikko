.class public abstract Ldef/bbn;
.super Ldef/bbj;
.source "BasicChoiceWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Returner:",
        "Ldef/bbn;",
        "Result:",
        "Ljava/lang/Object;",
        "Cancel:",
        "Ljava/lang/Object;",
        "Checked:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bbj<",
        "TReturner;TResult;TCancel;TChecked;>;"
    }
.end annotation


# instance fields
.field cEi:Z

.field cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cEl:Z

.field qZ:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x4L
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 38
    invoke-direct {p0, p1}, Ldef/bbj;-><init>(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 28
    iput-boolean p1, p0, Ldef/bbn;->cEi:Z

    const/4 v0, 0x2

    .line 29
    iput v0, p0, Ldef/bbn;->qZ:I

    .line 35
    iput-boolean p1, p0, Ldef/bbn;->cEl:Z

    return-void
.end method


# virtual methods
.method public aO(Ljava/lang/Object;)Ldef/bbn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TChecked;)TReturner;"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Ldef/bbn;->cEd:Ljava/lang/Object;

    return-object p0
.end method

.method public c(Lcom/mimikko/mimikkoui/photo_process/album/e;)Ldef/bbn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)TReturner;"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Ldef/bbn;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-object p0
.end method

.method public d(Lcom/mimikko/mimikkoui/photo_process/album/e;)Ldef/bbn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;)TReturner;"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Ldef/bbn;->cEk:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-object p0
.end method

.method public ep(Z)Ldef/bbn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TReturner;"
        }
    .end annotation

    .line 45
    iput-boolean p1, p0, Ldef/bbn;->cEi:Z

    return-object p0
.end method

.method public eq(Z)Ldef/bbn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TReturner;"
        }
    .end annotation

    .line 85
    iput-boolean p1, p0, Ldef/bbn;->cEl:Z

    return-object p0
.end method

.method public mC(I)Ldef/bbn;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x4L
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 53
    iput p1, p0, Ldef/bbn;->qZ:I

    return-object p0
.end method
