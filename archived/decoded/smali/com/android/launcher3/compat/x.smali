.class public Lcom/android/launcher3/compat/x;
.super Lcom/android/launcher3/compat/w;
.source "UserManagerCompatVNMr1.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x19
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/android/launcher3/compat/w;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public isDemoUser()Z
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/android/launcher3/compat/x;->Sm:Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isDemoUser()Z

    move-result v0

    return v0
.end method
