.class Lcom/android/launcher3/notification/NotificationMainView$1;
.super Ljava/lang/Object;
.source "NotificationMainView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/notification/NotificationMainView;->b(FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic agu:Z

.field final synthetic agv:Lcom/android/launcher3/notification/NotificationMainView;


# direct methods
.method constructor <init>(Lcom/android/launcher3/notification/NotificationMainView;Z)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationMainView$1;->agv:Lcom/android/launcher3/notification/NotificationMainView;

    iput-boolean p2, p0, Lcom/android/launcher3/notification/NotificationMainView$1;->agu:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView$1;->agv:Lcom/android/launcher3/notification/NotificationMainView;

    invoke-static {v0}, Lcom/android/launcher3/notification/NotificationMainView;->a(Lcom/android/launcher3/notification/NotificationMainView;)Lcom/android/launcher3/touch/SwipeDetector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/touch/SwipeDetector;->sA()V

    .line 183
    iget-boolean v0, p0, Lcom/android/launcher3/notification/NotificationMainView$1;->agu:Z

    if-eqz v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationMainView$1;->agv:Lcom/android/launcher3/notification/NotificationMainView;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationMainView;->rW()V

    :cond_0
    return-void
.end method
