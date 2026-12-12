.class public final Ldef/bfl;
.super Ljava/lang/Object;
.source "ThemeAgent.java"

# interfaces
.implements Ldef/beu;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfl$a;
    }
.end annotation


# instance fields
.field cRE:Ldef/beu;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ldef/bfm;

    invoke-direct {v0}, Ldef/bfm;-><init>()V

    iput-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    return-void
.end method

.method public static aty()Ldef/bfl;
    .locals 1

    .line 25
    sget-object v0, Ldef/bfl$a;->cRF:Ldef/bfl;

    return-object v0
.end method


# virtual methods
.method public D(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1, p2}, Ldef/beu;->D(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public E(Landroid/content/Context;I)V
    .locals 1

    .line 69
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1, p2}, Ldef/beu;->E(Landroid/content/Context;I)V

    return-void
.end method

.method public a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 39
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Ldef/beu;->a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 44
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Ldef/beu;->a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ldef/bet;III)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 49
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Ldef/beu;->a(Landroid/content/Context;Ldef/bet;III)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/content/Context;Ldef/bfa;)Z
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bfa;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1, p2}, Ldef/beu;->b(Landroid/content/Context;Ldef/bfa;)Z

    move-result p1

    return p1
.end method

.method public fL(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1}, Ldef/beu;->fL(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public fM(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1}, Ldef/beu;->fM(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public fN(Landroid/content/Context;)Ljava/util/Set;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/bfl;->cRE:Ldef/beu;

    invoke-interface {v0, p1}, Ldef/beu;->fN(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
