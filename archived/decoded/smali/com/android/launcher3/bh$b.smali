.class public Lcom/android/launcher3/bh$b;
.super Landroid/os/AsyncTask;
.source "WidgetPreviewLoader.java"

# interfaces
.implements Landroid/os/CancellationSignal$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/bh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;",
        "Landroid/os/CancellationSignal$OnCancelListener;"
    }
.end annotation


# instance fields
.field final synthetic JO:Lcom/android/launcher3/bh;

.field final JR:Lcom/android/launcher3/bh$c;

.field private final JS:Lcom/android/launcher3/model/p;

.field private final JT:I

.field private final JU:I

.field private final JV:Lcom/android/launcher3/widget/WidgetCell;

.field private final JW:Z

.field private final JX:Lcom/android/launcher3/BaseActivity;

.field JY:[J

.field JZ:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/android/launcher3/bh;Lcom/android/launcher3/bh$c;Lcom/android/launcher3/model/p;IILcom/android/launcher3/widget/WidgetCell;Z)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 543
    iput-object p2, p0, Lcom/android/launcher3/bh$b;->JR:Lcom/android/launcher3/bh$c;

    .line 544
    iput-object p3, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    .line 545
    iput p5, p0, Lcom/android/launcher3/bh$b;->JT:I

    .line 546
    iput p4, p0, Lcom/android/launcher3/bh$b;->JU:I

    .line 547
    iput-object p6, p0, Lcom/android/launcher3/bh$b;->JV:Lcom/android/launcher3/widget/WidgetCell;

    .line 548
    iput-boolean p7, p0, Lcom/android/launcher3/bh$b;->JW:Z

    .line 549
    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JV:Lcom/android/launcher3/widget/WidgetCell;

    invoke-virtual {p1}, Lcom/android/launcher3/widget/WidgetCell;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/BaseActivity;->K(Landroid/content/Context;)Lcom/android/launcher3/BaseActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/bh$b;->JX:Lcom/android/launcher3/BaseActivity;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 9

    .line 561
    invoke-virtual {p0}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return-object v0

    .line 564
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object p1, p1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    monitor-enter p1

    .line 566
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, v1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 567
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 568
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget v4, p0, Lcom/android/launcher3/bh$b;->JU:I

    if-ne v3, v4, :cond_1

    .line 569
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iget v4, p0, Lcom/android/launcher3/bh$b;->JT:I

    if-ne v3, v4, :cond_1

    .line 571
    iget-object v1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, v1, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    move-object v2, v0

    .line 575
    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_3

    .line 579
    iget p1, p0, Lcom/android/launcher3/bh$b;->JU:I

    iget v1, p0, Lcom/android/launcher3/bh$b;->JT:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_3
    move-object v6, v2

    .line 582
    invoke-virtual {p0}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_4

    return-object v6

    .line 585
    :cond_4
    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v1, p0, Lcom/android/launcher3/bh$b;->JR:Lcom/android/launcher3/bh$c;

    invoke-virtual {p1, v1, v6, p0}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/bh$c;Landroid/graphics/Bitmap;Lcom/android/launcher3/bh$b;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 587
    invoke-virtual {p0}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_9

    if-nez p1, :cond_9

    .line 591
    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    iget-object p1, p1, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    iget-object p1, p1, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    .line 592
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->oW()Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    goto :goto_2

    :cond_6
    :goto_1
    const/4 p1, 0x1

    :goto_2
    if-eqz p1, :cond_8

    .line 593
    iget-object p1, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    iget-object v0, v0, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    iget-object v0, v0, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget-boolean v0, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    .line 594
    invoke-static {v0}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/bh;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_7
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JR:Lcom/android/launcher3/bh$c;

    iget-object v0, v0, Lcom/android/launcher3/bh$c;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 593
    :goto_3
    invoke-virtual {p1, v0}, Lcom/android/launcher3/bh;->aC(Ljava/lang/String;)[J

    move-result-object v0

    :cond_8
    iput-object v0, p0, Lcom/android/launcher3/bh$b;->JY:[J

    .line 598
    iget-object v3, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v4, p0, Lcom/android/launcher3/bh$b;->JX:Lcom/android/launcher3/BaseActivity;

    iget-object v5, p0, Lcom/android/launcher3/bh$b;->JS:Lcom/android/launcher3/model/p;

    iget v7, p0, Lcom/android/launcher3/bh$b;->JU:I

    iget v8, p0, Lcom/android/launcher3/bh$b;->JT:I

    invoke-static/range {v3 .. v8}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/bh;Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/model/p;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_9
    return-object p1

    :catchall_0
    move-exception v0

    .line 575
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 529
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/bh$b;->a([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public onCancel()V
    .locals 2

    const/4 v0, 0x1

    .line 652
    invoke-virtual {p0, v0}, Lcom/android/launcher3/bh$b;->cancel(Z)Z

    .line 659
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JZ:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 660
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/android/launcher3/bh$b$3;

    invoke-direct {v1, p0}, Lcom/android/launcher3/bh$b$3;-><init>(Lcom/android/launcher3/bh$b;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method protected onCancelled(Landroid/graphics/Bitmap;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 639
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/android/launcher3/bh$b$2;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/bh$b$2;-><init>(Lcom/android/launcher3/bh$b;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method protected bridge synthetic onCancelled(Ljava/lang/Object;)V
    .locals 0

    .line 529
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/bh$b;->onCancelled(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 605
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JV:Lcom/android/launcher3/widget/WidgetCell;

    iget-boolean v1, p0, Lcom/android/launcher3/bh$b;->JW:Z

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/widget/WidgetCell;->b(Landroid/graphics/Bitmap;Z)V

    .line 608
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JY:[J

    if-eqz v0, :cond_0

    .line 609
    iget-object v0, p0, Lcom/android/launcher3/bh$b;->JO:Lcom/android/launcher3/bh;

    iget-object v0, v0, Lcom/android/launcher3/bh;->xu:Landroid/os/Handler;

    new-instance v1, Lcom/android/launcher3/bh$b$1;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/bh$b$1;-><init>(Lcom/android/launcher3/bh$b;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 629
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/bh$b;->JZ:Landroid/graphics/Bitmap;

    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 529
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/bh$b;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
