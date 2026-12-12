.class Lcom/android/launcher3/bh$b$1;
.super Ljava/lang/Object;
.source "WidgetPreviewLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/bh$b;->onPostExecute(Landroid/graphics/Bitmap;)V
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

    .line 609
    iput-object p1, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iput-object p2, p0, Lcom/android/launcher3/bh$b$1;->Ka:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 612
    iget-object v0, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    invoke-virtual {v0}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 615
    iget-object v0, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v0, v0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v1, v1, Lcom/android/launcher3/bh$b;->JR:Lcom/android/launcher3/bh$c;

    iget-object v2, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v2, v2, Lcom/android/launcher3/bh$b;->JY:[J

    iget-object v3, p0, Lcom/android/launcher3/bh$b$1;->Ka:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/bh$c;[JLandroid/graphics/Bitmap;)V

    .line 616
    iget-object v0, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v1, p0, Lcom/android/launcher3/bh$b$1;->Ka:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/android/launcher3/bh$b;->JZ:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 620
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v0, v0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    monitor-enter v0

    .line 621
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh$b$1;->Kb:Lcom/android/launcher3/bh$b;

    iget-object v1, v1, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, v1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/launcher3/bh$b$1;->Ka:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 622
    monitor-exit v0

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
