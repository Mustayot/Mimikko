.class Lcom/android/launcher3/testing/MemoryTracker$1;
.super Landroid/os/Handler;
.source "MemoryTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/testing/MemoryTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ajJ:Lcom/android/launcher3/testing/MemoryTracker;


# direct methods
.method constructor <init>(Lcom/android/launcher3/testing/MemoryTracker;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 73
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x3

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 82
    :pswitch_0
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    invoke-virtual {p1}, Lcom/android/launcher3/testing/MemoryTracker;->update()V

    .line 83
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    iget-object p1, p1, Lcom/android/launcher3/testing/MemoryTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 84
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    iget-object p1, p1, Lcom/android/launcher3/testing/MemoryTracker;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 79
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    iget-object p1, p1, Lcom/android/launcher3/testing/MemoryTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0

    .line 75
    :pswitch_2
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    iget-object p1, p1, Lcom/android/launcher3/testing/MemoryTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 76
    iget-object p1, p0, Lcom/android/launcher3/testing/MemoryTracker$1;->ajJ:Lcom/android/launcher3/testing/MemoryTracker;

    iget-object p1, p1, Lcom/android/launcher3/testing/MemoryTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
