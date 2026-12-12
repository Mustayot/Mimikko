.class public Lcom/android/launcher3/compat/v;
.super Lcom/android/launcher3/compat/u;
.source "UserManagerCompatVM.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x17
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/u;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getUserCreationTime(Landroid/os/UserHandle;)J
    .locals 2

    .line 34
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/v;->Sm:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getUserCreationTime(Landroid/os/UserHandle;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 36
    :catch_0
    invoke-super {p0, p1}, Lcom/android/launcher3/compat/u;->getUserCreationTime(Landroid/os/UserHandle;)J

    move-result-wide v0

    return-wide v0
.end method
