.class final Lcom/android/launcher3/LauncherModel$2;
.super Ljava/lang/Object;
.source "LauncherModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->e(Lcom/android/launcher3/aa;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic CR:J

.field final synthetic CS:Lcom/android/launcher3/aa;

.field final synthetic CU:[Ljava/lang/StackTraceElement;


# direct methods
.method constructor <init>(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V
    .locals 0

    .line 266
    iput-wide p1, p0, Lcom/android/launcher3/LauncherModel$2;->CR:J

    iput-object p3, p0, Lcom/android/launcher3/LauncherModel$2;->CS:Lcom/android/launcher3/aa;

    iput-object p4, p0, Lcom/android/launcher3/LauncherModel$2;->CU:[Ljava/lang/StackTraceElement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 268
    sget-object v0, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    monitor-enter v0

    .line 269
    :try_start_0
    iget-wide v1, p0, Lcom/android/launcher3/LauncherModel$2;->CR:J

    iget-object v3, p0, Lcom/android/launcher3/LauncherModel$2;->CS:Lcom/android/launcher3/aa;

    iget-object v4, p0, Lcom/android/launcher3/LauncherModel$2;->CU:[Ljava/lang/StackTraceElement;

    invoke-static {v1, v2, v3, v4}, Lcom/android/launcher3/LauncherModel;->a(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    .line 270
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
