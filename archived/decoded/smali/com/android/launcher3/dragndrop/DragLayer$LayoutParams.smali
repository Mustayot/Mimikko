.class public Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;
.super Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;
.source "DragLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/DragLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field public VK:Z

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 517
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;-><init>(II)V

    const/4 p1, 0x0

    .line 510
    iput-boolean p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 513
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 510
    iput-boolean p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 521
    invoke-direct {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 510
    iput-boolean p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    .line 537
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 529
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    return v0
.end method

.method public getX()I
    .locals 1

    .line 545
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 553
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    return v0
.end method

.method public setHeight(I)V
    .locals 0

    .line 533
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 525
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    return-void
.end method

.method public setX(I)V
    .locals 0

    .line 541
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 549
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    return-void
.end method
