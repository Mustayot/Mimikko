.class Lcom/android/launcher3/AppWidgetResizeFrame$a;
.super Ljava/lang/Object;
.source "AppWidgetResizeFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/AppWidgetResizeFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field public end:I

.field public start:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 514
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V
    .locals 0

    .line 514
    invoke-direct {p0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>()V

    return-void
.end method


# virtual methods
.method public L(I)I
    .locals 2

    .line 519
    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    iget v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    invoke-static {p1, v0, v1}, Lcom/android/launcher3/bf;->c(III)I

    move-result p1

    return p1
.end method

.method public a(ZZIIILcom/android/launcher3/AppWidgetResizeFrame$a;)I
    .locals 0

    .line 552
    invoke-virtual {p0, p1, p2, p3, p6}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->a(ZZILcom/android/launcher3/AppWidgetResizeFrame$a;)V

    .line 553
    iget p3, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    if-gez p3, :cond_0

    const/4 p3, 0x0

    .line 554
    iput p3, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    .line 556
    :cond_0
    iget p3, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    if-le p3, p5, :cond_1

    .line 557
    iput p5, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    .line 559
    :cond_1
    invoke-virtual {p6}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p3

    if-ge p3, p4, :cond_3

    if-eqz p1, :cond_2

    .line 561
    iget p1, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    sub-int/2addr p1, p4

    iput p1, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    .line 563
    iget p1, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    add-int/2addr p1, p4

    iput p1, p6, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    :cond_3
    :goto_0
    if-eqz p2, :cond_4

    .line 566
    invoke-virtual {p6}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p2

    :goto_1
    sub-int/2addr p1, p2

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p1

    invoke-virtual {p6}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p2

    goto :goto_1

    :goto_2
    return p1
.end method

.method public a(ZZILcom/android/launcher3/AppWidgetResizeFrame$a;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 536
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    add-int/2addr p1, p3

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    :goto_0
    iput p1, p4, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    if-eqz p2, :cond_1

    .line 537
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    add-int/2addr p1, p3

    goto :goto_1

    :cond_1
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    :goto_1
    iput p1, p4, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    return-void
.end method

.method public set(II)V
    .locals 0

    .line 523
    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    .line 524
    iput p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    return-void
.end method

.method public size()I
    .locals 2

    .line 528
    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->end:I

    iget v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    sub-int/2addr v0, v1

    return v0
.end method
