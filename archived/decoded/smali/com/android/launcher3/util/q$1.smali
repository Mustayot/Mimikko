.class final Lcom/android/launcher3/util/q$1;
.super Ljava/lang/Object;
.source "ManagedProfileHeuristic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/q;->a(Landroid/content/Context;Ljava/util/List;Landroid/os/UserHandle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/android/launcher3/util/q$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/android/launcher3/util/q$1;->val$context:Landroid/content/Context;

    const/4 v1, 0x4

    invoke-static {v1, v0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(ILandroid/content/Context;)V

    return-void
.end method
