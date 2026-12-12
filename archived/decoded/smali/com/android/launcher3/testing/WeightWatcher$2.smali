.class Lcom/android/launcher3/testing/WeightWatcher$2;
.super Ljava/lang/Object;
.source "WeightWatcher.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/testing/WeightWatcher;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ajW:Lcom/android/launcher3/testing/WeightWatcher;


# direct methods
.method constructor <init>(Lcom/android/launcher3/testing/WeightWatcher;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/launcher3/testing/WeightWatcher$2;->ajW:Lcom/android/launcher3/testing/WeightWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 93
    iget-object p1, p0, Lcom/android/launcher3/testing/WeightWatcher$2;->ajW:Lcom/android/launcher3/testing/WeightWatcher;

    check-cast p2, Lcom/android/launcher3/testing/MemoryTracker$a;

    invoke-virtual {p2}, Lcom/android/launcher3/testing/MemoryTracker$a;->su()Lcom/android/launcher3/testing/MemoryTracker;

    move-result-object p2

    iput-object p2, p1, Lcom/android/launcher3/testing/WeightWatcher;->ajV:Lcom/android/launcher3/testing/MemoryTracker;

    .line 94
    iget-object p1, p0, Lcom/android/launcher3/testing/WeightWatcher$2;->ajW:Lcom/android/launcher3/testing/WeightWatcher;

    invoke-virtual {p1}, Lcom/android/launcher3/testing/WeightWatcher;->initViews()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 98
    iget-object p1, p0, Lcom/android/launcher3/testing/WeightWatcher$2;->ajW:Lcom/android/launcher3/testing/WeightWatcher;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/launcher3/testing/WeightWatcher;->ajV:Lcom/android/launcher3/testing/MemoryTracker;

    return-void
.end method
