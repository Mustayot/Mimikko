.class public abstract Lcom/android/launcher3/util/z$b;
.super Landroid/database/ContentObserver;
.source "SettingsObserver.java"

# interfaces
.implements Lcom/android/launcher3/util/z;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/z;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# instance fields
.field private Ii:Landroid/content/ContentResolver;

.field private anh:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;)V
    .locals 1

    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/util/z$b;->Ii:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public varargs b(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 79
    iput-object p1, p0, Lcom/android/launcher3/util/z$b;->anh:Ljava/lang/String;

    .line 80
    iget-object p1, p0, Lcom/android/launcher3/util/z$b;->Ii:Landroid/content/ContentResolver;

    iget-object v0, p0, Lcom/android/launcher3/util/z$b;->anh:Ljava/lang/String;

    .line 81
    invoke-static {v0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    .line 80
    invoke-virtual {p1, v0, v1, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 82
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v2, p2, v0

    .line 83
    iget-object v3, p0, Lcom/android/launcher3/util/z$b;->Ii:Landroid/content/ContentResolver;

    .line 84
    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 83
    invoke-virtual {v3, v2, v1, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 86
    invoke-virtual {p0, p1}, Lcom/android/launcher3/util/z$b;->onChange(Z)V

    return-void
.end method

.method public onChange(Z)V
    .locals 2

    .line 96
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 97
    iget-object p1, p0, Lcom/android/launcher3/util/z$b;->Ii:Landroid/content/ContentResolver;

    iget-object v0, p0, Lcom/android/launcher3/util/z$b;->anh:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/util/z$b;->ah(Z)V

    return-void
.end method

.method public unregister()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/android/launcher3/util/z$b;->Ii:Landroid/content/ContentResolver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method
