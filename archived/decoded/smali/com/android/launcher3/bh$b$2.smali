.class Lcom/android/launcher3/bh$b$2;
.super Ljava/lang/Object;
.source "WidgetPreviewLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bh$b;->onCancelled(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Ka:Landroid/graphics/Bitmap;

.field final synthetic Kb:Lcom/android/launcher3/bh$b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/bh$b;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 639
    iput-object p1, p0, Lcom/android/launcher3/bh$b$2;->Kb:Lcom/android/launcher3/bh$b;

    iput-object p2, p0, Lcom/android/launcher3/bh$b$2;->Ka:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/android/launcher3/bh$b$2;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v0, v0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    monitor-enter v0

    .line 643
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh$b$2;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v1, v1, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, v1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/launcher3/bh$b$2;->Ka:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 644
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
