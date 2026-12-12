.class public abstract Ldef/beq;
.super Ljava/lang/Object;
.source "AbsThemePlugin.java"

# interfaces
.implements Ldef/bew;


# instance fields
.field cQG:Ldef/bfa;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs a([Landroid/graphics/Bitmap;)V
    .locals 3

    .line 31
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 32
    invoke-static {v2}, Ldef/bfd;->F(Landroid/graphics/Bitmap;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Landroid/content/Context;Ldef/bfa;)Z
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 16
    iput-object p2, p0, Ldef/beq;->cQG:Ldef/bfa;

    const/4 p1, 0x1

    return p1
.end method

.method public atl()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public nG(I)Landroid/graphics/Bitmap;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method
