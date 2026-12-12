.class public abstract Ldef/bbo;
.super Ldef/bbj;
.source "BasicGalleryWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Returner:",
        "Ldef/bbo;",
        "Result:",
        "Ljava/lang/Object;",
        "Cancel:",
        "Ljava/lang/Object;",
        "Checked:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bbj<",
        "TReturner;",
        "Ljava/util/ArrayList<",
        "TResult;>;TCancel;",
        "Ljava/util/ArrayList<",
        "TChecked;>;>;"
    }
.end annotation


# instance fields
.field cEm:Z

.field cEn:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0xffL
    .end annotation
.end field

.field mCurrentPosition:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffL
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Ldef/bbj;-><init>(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 28
    iput p1, p0, Ldef/bbo;->mCurrentPosition:I

    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, Ldef/bbo;->cEm:Z

    const/16 p1, 0x50

    .line 31
    iput p1, p0, Ldef/bbo;->cEn:I

    return-void
.end method


# virtual methods
.method public er(Z)Ldef/bbo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TReturner;"
        }
    .end annotation

    .line 58
    iput-boolean p1, p0, Ldef/bbo;->cEm:Z

    return-object p0
.end method

.method public mD(I)Ldef/bbo;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffL
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 50
    iput p1, p0, Ldef/bbo;->mCurrentPosition:I

    return-object p0
.end method

.method public mE(I)Ldef/bbo;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0xffL
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 66
    iput p1, p0, Ldef/bbo;->cEn:I

    return-object p0
.end method

.method public final v(Ljava/util/ArrayList;)Ldef/bbo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "TChecked;>;)TReturner;"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Ldef/bbo;->cEc:Ljava/lang/Object;

    return-object p0
.end method
