.class Lcom/android/launcher3/bh$b$3;
.super Ljava/lang/Object;
.source "WidgetPreviewLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bh$b;->onCancel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Kb:Lcom/android/launcher3/bh$b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/bh$b;)V
    .locals 0

    .line 660
    iput-object p1, p0, Lcom/android/launcher3/bh$b$3;->Kb:Lcom/android/launcher3/bh$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 663
    iget-object v0, p0, Lcom/android/launcher3/bh$b$3;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v0, v0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    monitor-enter v0

    .line 664
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh$b$3;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v1, v1, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, v1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/launcher3/bh$b$3;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v2, v2, Lcom/android/launcher3/bh$b;->JZ:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 665
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 666
    iget-object v0, p0, Lcom/android/launcher3/bh$b$3;->Kb:Lcom/android/launcher3/bh$b;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/launcher3/bh$b;->JZ:Landroid/graphics/Bitmap;

    return-void

    :catchall_0
    move-exception v1

    .line 665
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
