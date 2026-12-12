.class public Lcom/android/launcher3/testing/WeightWatcher;
.super Landroid/widget/LinearLayout;
.source "WeightWatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/testing/WeightWatcher$ProcessWatcher;
    }
.end annotation


# static fields
.field private static final MSG_STOP:I = 0x2

.field private static final ajC:I = 0x1

.field private static final ajD:I = 0x3

.field private static final ajQ:I = -0x670000

.field private static final ajR:I = -0x663400

.field private static final ajS:I = -0x1

.field private static final ajT:I = -0x40000000

.field private static final ajU:I = 0x1388


# instance fields
.field ajV:Lcom/android/launcher3/testing/MemoryTracker;

.field mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 89
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 58
    new-instance p2, Lcom/android/launcher3/testing/WeightWatcher$1;

    invoke-direct {p2, p0}, Lcom/android/launcher3/testing/WeightWatcher$1;-><init>(Lcom/android/launcher3/testing/WeightWatcher;)V

    iput-object p2, p0, Lcom/android/launcher3/testing/WeightWatcher;->mHandler:Landroid/os/Handler;

    .line 91
    new-instance p2, Lcom/android/launcher3/testing/WeightWatcher$2;

    invoke-direct {p2, p0}, Lcom/android/launcher3/testing/WeightWatcher$2;-><init>(Lcom/android/launcher3/testing/WeightWatcher;)V

    .line 101
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/launcher3/testing/MemoryTracker;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 104
    invoke-virtual {p0, v1}, Lcom/android/launcher3/testing/WeightWatcher;->setOrientation(I)V

    const/high16 p1, -0x40000000    # -2.0f

    .line 106
    invoke-virtual {p0, p1}, Lcom/android/launcher3/testing/WeightWatcher;->setBackgroundColor(I)V

    return-void
.end method

.method static d([II)I
    .locals 2

    const/4 v0, 0x0

    .line 52
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 53
    aget v1, p0, v0

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public initViews()V
    .locals 4

    .line 110
    invoke-virtual {p0}, Lcom/android/launcher3/testing/WeightWatcher;->removeAllViews()V

    .line 111
    iget-object v0, p0, Lcom/android/launcher3/testing/WeightWatcher;->ajV:Lcom/android/launcher3/testing/MemoryTracker;

    invoke-virtual {v0}, Lcom/android/launcher3/testing/MemoryTracker;->ss()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 112
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 113
    new-instance v2, Lcom/android/launcher3/testing/WeightWatcher$ProcessWatcher;

    invoke-virtual {p0}, Lcom/android/launcher3/testing/WeightWatcher;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/android/launcher3/testing/WeightWatcher$ProcessWatcher;-><init>(Lcom/android/launcher3/testing/WeightWatcher;Landroid/content/Context;)V

    .line 114
    aget v3, v0, v1

    invoke-virtual {v2, v3}, Lcom/android/launcher3/testing/WeightWatcher$ProcessWatcher;->setPid(I)V

    .line 115
    invoke-virtual {p0, v2}, Lcom/android/launcher3/testing/WeightWatcher;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 121
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/testing/WeightWatcher;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .line 127
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/testing/WeightWatcher;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
