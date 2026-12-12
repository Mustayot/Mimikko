.class Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;
.super Ljava/lang/Object;
.source "AppWidgetsRestoredReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/AppWidgetsRestoredReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ql:[I

.field final synthetic qm:[I

.field final synthetic qn:Landroid/content/BroadcastReceiver$PendingResult;

.field final synthetic qo:Lcom/android/launcher3/AppWidgetsRestoredReceiver;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/launcher3/AppWidgetsRestoredReceiver;Landroid/content/Context;[I[ILandroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->qo:Lcom/android/launcher3/AppWidgetsRestoredReceiver;

    iput-object p2, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->ql:[I

    iput-object p4, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->qm:[I

    iput-object p5, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->qn:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->ql:[I

    iget-object v2, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->qm:[I

    invoke-static {v0, v1, v2}, Lcom/android/launcher3/AppWidgetsRestoredReceiver;->a(Landroid/content/Context;[I[I)V

    .line 43
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetsRestoredReceiver$1;->qn:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void
.end method
