.class public Lcom/android/launcher3/testing/MemoryTracker$b;
.super Ljava/lang/Object;
.source "MemoryTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/testing/MemoryTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public ajK:J

.field public ajL:J

.field public ajM:[J

.field public ajN:[J

.field public ajO:J

.field public ajP:I

.field public name:Ljava/lang/String;

.field public pid:I

.field public startTime:J


# direct methods
.method public constructor <init>(ILjava/lang/String;J)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 51
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->ajM:[J

    .line 52
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->ajN:[J

    const-wide/16 v0, 0x1

    .line 54
    iput-wide v0, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->ajO:J

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->ajP:I

    .line 57
    iput p1, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->pid:I

    .line 58
    iput-object p2, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->name:Ljava/lang/String;

    .line 59
    iput-wide p3, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->startTime:J

    return-void
.end method


# virtual methods
.method public sv()J
    .locals 4

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/launcher3/testing/MemoryTracker$b;->startTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
