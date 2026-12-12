.class public Lcom/android/launcher3/PagedView$LayoutParams;
.super Landroid/view/ViewGroup$LayoutParams;
.source "PagedView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/PagedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field public GV:Z

.field public GW:Z

.field public GX:Z


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 641
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const/4 p1, 0x0

    .line 630
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    const/4 p2, 0x1

    .line 632
    iput-boolean p2, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    .line 635
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GX:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 645
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 630
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    const/4 p2, 0x1

    .line 632
    iput-boolean p2, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    .line 635
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GX:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 649
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 630
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    const/4 v0, 0x1

    .line 632
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    .line 635
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView$LayoutParams;->GX:Z

    return-void
.end method
