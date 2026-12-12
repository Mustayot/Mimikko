.class final Lcom/android/launcher3/compat/l$1;
.super Ljava/lang/Object;
.source "LauncherAppsCompatVO.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/compat/l;->a(Landroid/content/Context;Landroid/content/pm/LauncherApps$PinItemRequest;J)Lcom/android/launcher3/bb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic Sy:J

.field final synthetic Sz:Landroid/content/pm/LauncherApps$PinItemRequest;


# direct methods
.method constructor <init>(JLandroid/content/pm/LauncherApps$PinItemRequest;)V
    .locals 0

    .line 122
    iput-wide p1, p0, Lcom/android/launcher3/compat/l$1;->Sy:J

    iput-object p3, p0, Lcom/android/launcher3/compat/l$1;->Sz:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 126
    :try_start_0
    iget-wide v0, p0, Lcom/android/launcher3/compat/l$1;->Sy:J

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    :catch_0
    iget-object v0, p0, Lcom/android/launcher3/compat/l$1;->Sz:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/compat/l$1;->Sz:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept()Z

    :cond_0
    return-void
.end method
