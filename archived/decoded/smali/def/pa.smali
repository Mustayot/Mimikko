.class public final Ldef/pa;
.super Lcom/bumptech/glide/m;
.source "DrawableTransitionOptions.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/m<",
        "Ldef/pa;",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/bumptech/glide/m;-><init>()V

    return-void
.end method

.method public static c(Ldef/rb$a;)Ldef/pa;
    .locals 1
    .param p0    # Ldef/rb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 56
    new-instance v0, Ldef/pa;

    invoke-direct {v0}, Ldef/pa;-><init>()V

    invoke-virtual {v0, p0}, Ldef/pa;->d(Ldef/rb$a;)Ldef/pa;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ldef/rb;)Ldef/pa;
    .locals 1
    .param p0    # Ldef/rb;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    new-instance v0, Ldef/pa;

    invoke-direct {v0}, Ldef/pa;-><init>()V

    invoke-virtual {v0, p0}, Ldef/pa;->d(Ldef/rb;)Ldef/pa;

    move-result-object p0

    return-object p0
.end method

.method public static cK(I)Ldef/pa;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 34
    new-instance v0, Ldef/pa;

    invoke-direct {v0}, Ldef/pa;-><init>()V

    invoke-virtual {v0, p0}, Ldef/pa;->cL(I)Ldef/pa;

    move-result-object p0

    return-object p0
.end method

.method public static f(Ldef/rf;)Ldef/pa;
    .locals 1
    .param p0    # Ldef/rf;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/rf<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)",
            "Ldef/pa;"
        }
    .end annotation

    .line 67
    new-instance v0, Ldef/pa;

    invoke-direct {v0}, Ldef/pa;-><init>()V

    invoke-virtual {v0, p0}, Ldef/pa;->b(Ldef/rf;)Lcom/bumptech/glide/m;

    move-result-object p0

    check-cast p0, Ldef/pa;

    return-object p0
.end method

.method public static zv()Ldef/pa;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 24
    new-instance v0, Ldef/pa;

    invoke-direct {v0}, Ldef/pa;-><init>()V

    invoke-virtual {v0}, Ldef/pa;->zw()Ldef/pa;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public cL(I)Ldef/pa;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 89
    new-instance v0, Ldef/rb$a;

    invoke-direct {v0, p1}, Ldef/rb$a;-><init>(I)V

    invoke-virtual {p0, v0}, Ldef/pa;->d(Ldef/rb$a;)Ldef/pa;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/rb$a;)Ldef/pa;
    .locals 0
    .param p1    # Ldef/rb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 108
    invoke-virtual {p1}, Ldef/rb$a;->By()Ldef/rb;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/pa;->d(Ldef/rb;)Ldef/pa;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/rb;)Ldef/pa;
    .locals 0
    .param p1    # Ldef/rb;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 99
    invoke-virtual {p0, p1}, Ldef/pa;->b(Ldef/rf;)Lcom/bumptech/glide/m;

    move-result-object p1

    check-cast p1, Ldef/pa;

    return-object p1
.end method

.method public zw()Ldef/pa;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 76
    new-instance v0, Ldef/rb$a;

    invoke-direct {v0}, Ldef/rb$a;-><init>()V

    invoke-virtual {p0, v0}, Ldef/pa;->d(Ldef/rb$a;)Ldef/pa;

    move-result-object v0

    return-object v0
.end method
