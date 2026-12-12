.class public final Ldef/ph;
.super Ljava/lang/Object;
.source "GifBitmapProvider.java"

# interfaces
.implements Ldef/li$a;


# instance fields
.field private final auo:Ldef/ml;

.field private final aut:Ldef/mi;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ml;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Ldef/ph;-><init>(Ldef/ml;Ldef/mi;)V

    return-void
.end method

.method public constructor <init>(Ldef/ml;Ldef/mi;)V
    .locals 0
    .param p2    # Ldef/mi;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Ldef/ph;->auo:Ldef/ml;

    .line 35
    iput-object p2, p0, Ldef/ph;->aut:Ldef/mi;

    return-void
.end method


# virtual methods
.method public a(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 1
    .param p3    # Landroid/graphics/Bitmap$Config;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 41
    iget-object v0, p0, Ldef/ph;->auo:Ldef/ml;

    invoke-interface {v0, p1, p2, p3}, Ldef/ml;->g(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public cp(I)[B
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 52
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    if-nez v0, :cond_0

    .line 53
    new-array p1, p1, [B

    return-object p1

    .line 55
    :cond_0
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    const-class v1, [B

    invoke-interface {v0, p1, v1}, Ldef/mi;->b(ILjava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public cq(I)[I
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 69
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    if-nez v0, :cond_0

    .line 70
    new-array p1, p1, [I

    return-object p1

    .line 72
    :cond_0
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    const-class v1, [I

    invoke-interface {v0, p1, v1}, Ldef/mi;->b(ILjava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    return-object p1
.end method

.method public g([I)V
    .locals 1
    .param p1    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 78
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    invoke-interface {v0, p1}, Ldef/mi;->put(Ljava/lang/Object;)V

    return-void
.end method

.method public m(Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    iget-object v0, p0, Ldef/ph;->auo:Ldef/ml;

    invoke-interface {v0, p1}, Ldef/ml;->n(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public q([B)V
    .locals 1
    .param p1    # [B
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 60
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    iget-object v0, p0, Ldef/ph;->aut:Ldef/mi;

    invoke-interface {v0, p1}, Ldef/mi;->put(Ljava/lang/Object;)V

    return-void
.end method
