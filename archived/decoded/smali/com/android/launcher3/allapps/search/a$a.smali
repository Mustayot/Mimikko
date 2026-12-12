.class public interface abstract Lcom/android/launcher3/allapps/search/a$a;
.super Ljava/lang/Object;
.source "AllAppsSearchBarController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/search/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/android/launcher3/discovery/b;Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;)V
    .param p1    # Lcom/android/launcher3/discovery/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract e(Ljava/lang/String;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/util/b;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract oy()V
.end method
