.class public Lcom/android/launcher3/m$a;
.super Ljava/lang/Object;
.source "DropTarget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public cancelled:Z

.field public wh:I

.field public wi:I

.field public wj:Z

.field public wk:Lcom/android/launcher3/dragndrop/DragView;

.field public wl:Lcom/android/launcher3/aa;

.field public wm:Lcom/android/launcher3/aa;

.field public wn:Lcom/android/launcher3/l;

.field public wo:Z

.field public wp:Ljava/lang/Runnable;

.field public wq:Z

.field public wr:Lcom/android/launcher3/accessibility/c;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 31
    iput v0, p0, Lcom/android/launcher3/m$a;->x:I

    .line 32
    iput v0, p0, Lcom/android/launcher3/m$a;->y:I

    .line 35
    iput v0, p0, Lcom/android/launcher3/m$a;->wh:I

    .line 38
    iput v0, p0, Lcom/android/launcher3/m$a;->wi:I

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/android/launcher3/m$a;->wj:Z

    const/4 v1, 0x0

    .line 47
    iput-object v1, p0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    .line 50
    iput-object v1, p0, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 53
    iput-object v1, p0, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    .line 56
    iput-object v1, p0, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    .line 62
    iput-object v1, p0, Lcom/android/launcher3/m$a;->wp:Ljava/lang/Runnable;

    .line 65
    iput-boolean v0, p0, Lcom/android/launcher3/m$a;->cancelled:Z

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/android/launcher3/m$a;->wq:Z

    return-void
.end method


# virtual methods
.method public final a([F)[F
    .locals 5

    const/4 v0, 0x2

    if-nez p1, :cond_0

    .line 82
    new-array p1, v0, [F

    .line 88
    :cond_0
    iget v1, p0, Lcom/android/launcher3/m$a;->x:I

    iget v2, p0, Lcom/android/launcher3/m$a;->wh:I

    sub-int/2addr v1, v2

    .line 89
    iget v2, p0, Lcom/android/launcher3/m$a;->y:I

    iget v3, p0, Lcom/android/launcher3/m$a;->wi:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    .line 92
    iget-object v4, p0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v4}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegion()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    div-int/2addr v4, v0

    add-int/2addr v1, v4

    int-to-float v1, v1

    aput v1, p1, v3

    const/4 v1, 0x1

    .line 93
    iget-object v3, p0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v3}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegion()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    div-int/2addr v3, v0

    add-int/2addr v2, v3

    int-to-float v0, v2

    aput v0, p1, v1

    return-object p1
.end method
