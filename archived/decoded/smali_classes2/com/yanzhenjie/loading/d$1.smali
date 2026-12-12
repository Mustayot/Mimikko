.class Lcom/yanzhenjie/loading/d$1;
.super Ljava/lang/Object;
.source "LoadingDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanzhenjie/loading/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dBX:Lcom/yanzhenjie/loading/d;


# direct methods
.method constructor <init>(Lcom/yanzhenjie/loading/d;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanzhenjie/loading/d$1;->dBX:Lcom/yanzhenjie/loading/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/yanzhenjie/loading/d$1;->dBX:Lcom/yanzhenjie/loading/d;

    invoke-virtual {p1}, Lcom/yanzhenjie/loading/d;->invalidateSelf()V

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/yanzhenjie/loading/d$1;->dBX:Lcom/yanzhenjie/loading/d;

    invoke-virtual {p1, p2, p3, p4}, Lcom/yanzhenjie/loading/d;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 46
    iget-object p1, p0, Lcom/yanzhenjie/loading/d$1;->dBX:Lcom/yanzhenjie/loading/d;

    invoke-virtual {p1, p2}, Lcom/yanzhenjie/loading/d;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
