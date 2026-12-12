.class public Lcom/android/launcher3/a;
.super Ljava/lang/Object;
.source "Alarm.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private pb:J

.field private pc:Z

.field private pd:Lcom/android/launcher3/aq;

.field private pe:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/android/launcher3/a;->pe:Z

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/a;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aq;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/android/launcher3/a;->pd:Lcom/android/launcher3/aq;

    return-void
.end method

.method public gF()V
    .locals 1

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/android/launcher3/a;->pe:Z

    return-void
.end method

.method public gG()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/android/launcher3/a;->pe:Z

    return v0
.end method

.method public o(J)V
    .locals 6

    .line 45
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 46
    iput-boolean v2, p0, Lcom/android/launcher3/a;->pe:Z

    .line 47
    iget-wide v3, p0, Lcom/android/launcher3/a;->pb:J

    add-long/2addr p1, v0

    .line 48
    iput-wide p1, p0, Lcom/android/launcher3/a;->pb:J

    .line 51
    iget-boolean p1, p0, Lcom/android/launcher3/a;->pc:Z

    if-eqz p1, :cond_0

    iget-wide p1, p0, Lcom/android/launcher3/a;->pb:J

    cmp-long v5, v3, p1

    if-lez v5, :cond_0

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/a;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lcom/android/launcher3/a;->pc:Z

    .line 55
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/a;->pc:Z

    if-nez p1, :cond_1

    .line 56
    iget-object p1, p0, Lcom/android/launcher3/a;->mHandler:Landroid/os/Handler;

    iget-wide v3, p0, Lcom/android/launcher3/a;->pb:J

    sub-long/2addr v3, v0

    invoke-virtual {p1, p0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 57
    iput-boolean v2, p0, Lcom/android/launcher3/a;->pc:Z

    :cond_1
    return-void
.end method

.method public run()V
    .locals 7

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lcom/android/launcher3/a;->pc:Z

    .line 68
    iget-boolean v1, p0, Lcom/android/launcher3/a;->pe:Z

    if-eqz v1, :cond_1

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 70
    iget-wide v3, p0, Lcom/android/launcher3/a;->pb:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_0

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/a;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x0

    iget-wide v5, p0, Lcom/android/launcher3/a;->pb:J

    sub-long/2addr v5, v1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Lcom/android/launcher3/a;->pc:Z

    goto :goto_0

    .line 76
    :cond_0
    iput-boolean v0, p0, Lcom/android/launcher3/a;->pe:Z

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/a;->pd:Lcom/android/launcher3/aq;

    if-eqz v0, :cond_1

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/a;->pd:Lcom/android/launcher3/aq;

    invoke-interface {v0, p0}, Lcom/android/launcher3/aq;->a(Lcom/android/launcher3/a;)V

    :cond_1
    :goto_0
    return-void
.end method
