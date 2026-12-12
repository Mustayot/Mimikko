.class Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;
.super Ljava/lang/Object;
.source "LoadingDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cIG:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;->cIG:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;->cIG:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->invalidateSelf()V

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;->cIG:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 46
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;->cIG:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
