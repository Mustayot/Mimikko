.class public abstract Ldef/qu;
.super Ldef/qk;
.source "SimpleTarget.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Z:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/qk<",
        "TZ;>;"
    }
.end annotation


# instance fields
.field private final height:I

.field private final width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/high16 v0, -0x80000000

    .line 75
    invoke-direct {p0, v0, v0}, Ldef/qu;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ldef/qk;-><init>()V

    .line 88
    iput p1, p0, Ldef/qu;->width:I

    .line 89
    iput p2, p0, Ldef/qu;->height:I

    return-void
.end method


# virtual methods
.method public final a(Ldef/qv;)V
    .locals 2
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 99
    iget v0, p0, Ldef/qu;->width:I

    iget v1, p0, Ldef/qu;->height:I

    invoke-static {v0, v1}, Ldef/rz;->ay(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    iget v0, p0, Ldef/qu;->width:I

    iget v1, p0, Ldef/qu;->height:I

    invoke-interface {p1, v0, v1}, Ldef/qv;->av(II)V

    return-void

    .line 100
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Width and height must both be > 0 or Target#SIZE_ORIGINAL, but given width: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/qu;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " and height: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/qu;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", either provide dimensions in the constructor or call override()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ldef/qv;)V
    .locals 0
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
