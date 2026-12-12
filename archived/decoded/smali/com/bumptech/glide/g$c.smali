.class final Lcom/bumptech/glide/g$c;
.super Ldef/qk;
.source "ListPreloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/qk<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field auU:I

.field auV:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 251
    invoke-direct {p0}, Ldef/qk;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/qv;)V
    .locals 2
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 261
    iget v0, p0, Lcom/bumptech/glide/g$c;->auV:I

    iget v1, p0, Lcom/bumptech/glide/g$c;->auU:I

    invoke-interface {p1, v0, v1}, Ldef/qv;->av(II)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ldef/re;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ldef/re<",
            "-",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public b(Ldef/qv;)V
    .locals 0
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method
