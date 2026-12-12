.class public abstract Ldef/bbm;
.super Ldef/bbn;
.source "BasicChoiceVideoWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Returner:",
        "Ldef/bbm;",
        "Result:",
        "Ljava/lang/Object;",
        "Cancel:",
        "Ljava/lang/Object;",
        "Checked:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bbn<",
        "TReturner;TResult;TCancel;TChecked;>;"
    }
.end annotation


# instance fields
.field cEf:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0x1L
    .end annotation
.end field

.field cEg:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field cEh:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0, p1}, Ldef/bbn;-><init>(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 30
    iput p1, p0, Ldef/bbm;->cEf:I

    const-wide v0, 0x7fffffffffffffffL

    .line 32
    iput-wide v0, p0, Ldef/bbm;->cEg:J

    .line 34
    iput-wide v0, p0, Ldef/bbm;->cEh:J

    return-void
.end method


# virtual methods
.method public cu(J)Ldef/bbm;
    .locals 0
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffffffffffL
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TReturner;"
        }
    .end annotation

    .line 49
    iput-wide p1, p0, Ldef/bbm;->cEg:J

    return-object p0
.end method

.method public cv(J)Ldef/bbm;
    .locals 0
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7fffffffffffffffL
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TReturner;"
        }
    .end annotation

    .line 57
    iput-wide p1, p0, Ldef/bbm;->cEh:J

    return-object p0
.end method

.method public mB(I)Ldef/bbm;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x1L
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 41
    iput p1, p0, Ldef/bbm;->cEf:I

    return-object p0
.end method
