.class public Lcom/android/launcher3/widget/a;
.super Lcom/android/launcher3/av;
.source "PendingAddShortcutInfo.java"


# instance fields
.field public afh:Lcom/android/launcher3/compat/q;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/compat/q;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/android/launcher3/av;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    .line 32
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/widget/a;->componentName:Landroid/content/ComponentName;

    .line 33
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/widget/a;->yl:Landroid/os/UserHandle;

    .line 34
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getItemType()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/widget/a;->ze:I

    return-void
.end method
