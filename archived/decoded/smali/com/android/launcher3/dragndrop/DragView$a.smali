.class Lcom/android/launcher3/dragndrop/DragView$a;
.super Landroid/graphics/drawable/ColorDrawable;
.source "DragView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/DragView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final mSize:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 697
    invoke-direct {p0, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 698
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView$a;->mSize:I

    return-void
.end method


# virtual methods
.method public getIntrinsicHeight()I
    .locals 1

    .line 703
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView$a;->mSize:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 708
    iget v0, p0, Lcom/android/launcher3/dragndrop/DragView$a;->mSize:I

    return v0
.end method
