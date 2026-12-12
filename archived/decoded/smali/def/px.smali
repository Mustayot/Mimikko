.class public abstract Ldef/px;
.super Ldef/qa;
.source "AppGlideModule.java"

# interfaces
.implements Ldef/py;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ldef/qa;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Landroid/content/Context;Lcom/bumptech/glide/e;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/e;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public zZ()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
