.class public abstract Lcom/android/launcher3/testing/LauncherExtension;
.super Lcom/android/launcher3/Launcher;
.source "LauncherExtension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/testing/LauncherExtension$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 30
    new-instance v0, Lcom/android/launcher3/testing/LauncherExtension$a;

    invoke-direct {v0, p0}, Lcom/android/launcher3/testing/LauncherExtension$a;-><init>(Lcom/android/launcher3/testing/LauncherExtension;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/testing/LauncherExtension;->a(Lcom/android/launcher3/ag;)Z

    .line 31
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method
