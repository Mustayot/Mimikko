.class public interface abstract Ldef/bew;
.super Ljava/lang/Object;
.source "IThemePlugin.java"


# virtual methods
.method public abstract a(Landroid/content/ComponentName;I)Landroid/graphics/Bitmap;
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x1eL
        .end annotation
    .end param
.end method

.method public abstract a(Landroid/graphics/Bitmap;Landroid/content/ComponentName;)Landroid/graphics/Bitmap;
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract a(Landroid/content/Context;Ldef/bfa;)Z
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract atl()Z
.end method

.method public abstract atm()Landroid/content/res/Resources;
.end method

.method public abstract atn()Landroid/graphics/Bitmap;
.end method

.method public abstract ato()Ljava/io/InputStream;
.end method

.method public abstract f(Landroid/content/ComponentName;)Landroid/graphics/Bitmap;
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract nG(I)Landroid/graphics/Bitmap;
.end method

.method public abstract nH(I)Landroid/graphics/Bitmap;
.end method

.method public abstract onDestroy()V
.end method
