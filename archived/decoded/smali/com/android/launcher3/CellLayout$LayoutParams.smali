.class public Lcom/android/launcher3/CellLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field public tN:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field public tO:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field public tP:I

.field public tQ:I

.field public tR:Z

.field public tS:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field public tT:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field public tU:Z

.field public tV:Z

.field public tW:Z

.field tX:Z

.field public x:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field public y:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field


# direct methods
.method public constructor <init>(IIII)V
    .locals 2

    const/4 v0, -0x1

    .line 2860
    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 v0, 0x1

    .line 2817
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    const/4 v1, 0x0

    .line 2822
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    .line 2828
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 2861
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 2862
    iput p2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 2863
    iput p3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2864
    iput p4, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 2840
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 2817
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    const/4 p2, 0x0

    .line 2822
    iput-boolean p2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    .line 2828
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 2841
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2842
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 2846
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 2817
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    const/4 v0, 0x0

    .line 2822
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    .line 2828
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 2847
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2848
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/CellLayout$LayoutParams;)V
    .locals 2

    .line 2852
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 v0, 0x1

    .line 2817
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    const/4 v1, 0x0

    .line 2822
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    .line 2828
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 2853
    iget v0, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 2854
    iget v0, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 2855
    iget v0, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2856
    iget p1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    return-void
.end method


# virtual methods
.method public a(IIZI)V
    .locals 7

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 2868
    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/CellLayout$LayoutParams;->a(IIZIFF)V

    return-void
.end method

.method public a(IIZIFF)V
    .locals 4

    .line 2880
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    if-eqz v0, :cond_3

    .line 2881
    iget v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2882
    iget v1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 2883
    iget-boolean v2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 2884
    :goto_0
    iget-boolean v3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v3, :cond_1

    iget v3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    goto :goto_1

    :cond_1
    iget v3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    :goto_1
    if-eqz p3, :cond_2

    sub-int/2addr p4, v2

    .line 2887
    iget p3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    sub-int v2, p4, p3

    :cond_2
    mul-int v0, v0, p1

    int-to-float p3, v0

    div-float/2addr p3, p5

    .line 2890
    iget p4, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->leftMargin:I

    int-to-float p4, p4

    sub-float/2addr p3, p4

    iget p4, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->rightMargin:I

    int-to-float p4, p4

    sub-float/2addr p3, p4

    float-to-int p3, p3

    iput p3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    mul-int v1, v1, p2

    int-to-float p3, v1

    div-float/2addr p3, p6

    .line 2891
    iget p4, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->topMargin:I

    int-to-float p4, p4

    sub-float/2addr p3, p4

    iget p4, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->bottomMargin:I

    int-to-float p4, p4

    sub-float/2addr p3, p4

    float-to-int p3, p3

    iput p3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    mul-int v2, v2, p1

    .line 2892
    iget p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->leftMargin:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    mul-int v3, v3, p2

    .line 2893
    iget p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, p1

    iput v3, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    :cond_3
    return-void
.end method

.method public getHeight()I
    .locals 1

    .line 2914
    iget v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 2906
    iget v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    return v0
.end method

.method public getX()I
    .locals 1

    .line 2922
    iget v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 2930
    iget v0, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    return v0
.end method

.method public setHeight(I)V
    .locals 0

    .line 2910
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 2902
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    return-void
.end method

.method public setX(I)V
    .locals 0

    .line 2918
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 2926
    iput p1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 2898
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
