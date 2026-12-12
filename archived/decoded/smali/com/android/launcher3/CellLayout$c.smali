.class Lcom/android/launcher3/CellLayout$c;
.super Lcom/android/launcher3/util/a;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field final tI:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/view/View;",
            "Lcom/android/launcher3/util/a;",
            ">;"
        }
    .end annotation
.end field

.field private final tJ:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/view/View;",
            "Lcom/android/launcher3/util/a;",
            ">;"
        }
    .end annotation
.end field

.field final tK:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field tL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field tM:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 2566
    invoke-direct {p0}, Lcom/android/launcher3/util/a;-><init>()V

    .line 2567
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    .line 2568
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tJ:Landroid/util/ArrayMap;

    .line 2569
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tK:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 2571
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/CellLayout$1;)V
    .locals 0

    .line 2566
    invoke-direct {p0}, Lcom/android/launcher3/CellLayout$c;-><init>()V

    return-void
.end method


# virtual methods
.method a(Landroid/view/View;Lcom/android/launcher3/util/a;)V
    .locals 1

    .line 2588
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2589
    iget-object p2, p0, Lcom/android/launcher3/CellLayout$c;->tJ:Landroid/util/ArrayMap;

    new-instance v0, Lcom/android/launcher3/util/a;

    invoke-direct {v0}, Lcom/android/launcher3/util/a;-><init>()V

    invoke-virtual {p2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2590
    iget-object p2, p0, Lcom/android/launcher3/CellLayout$c;->tK:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/graphics/Rect;",
            ")V"
        }
    .end annotation

    .line 2599
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 2600
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    if-eqz v0, :cond_0

    .line 2602
    iget v0, v1, Lcom/android/launcher3/util/a;->tN:I

    iget v2, v1, Lcom/android/launcher3/util/a;->tO:I

    iget v3, v1, Lcom/android/launcher3/util/a;->tN:I

    iget v4, v1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v3, v4

    iget v4, v1, Lcom/android/launcher3/util/a;->tO:I

    iget v1, v1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v4, v1

    invoke-virtual {p2, v0, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    const/4 v0, 0x0

    goto :goto_0

    .line 2605
    :cond_0
    iget v2, v1, Lcom/android/launcher3/util/a;->tN:I

    iget v3, v1, Lcom/android/launcher3/util/a;->tO:I

    iget v4, v1, Lcom/android/launcher3/util/a;->tN:I

    iget v5, v1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v4, v5

    iget v5, v1, Lcom/android/launcher3/util/a;->tO:I

    iget v1, v1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v5, v1

    invoke-virtual {p2, v2, v3, v4, v5}, Landroid/graphics/Rect;->union(IIII)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method hJ()I
    .locals 2

    .line 2594
    iget v0, p0, Lcom/android/launcher3/CellLayout$c;->spanX:I

    iget v1, p0, Lcom/android/launcher3/CellLayout$c;->spanY:I

    mul-int v0, v0, v1

    return v0
.end method

.method restore()V
    .locals 4

    .line 2582
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tJ:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 2583
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/a;

    iget-object v3, p0, Lcom/android/launcher3/CellLayout$c;->tJ:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/util/a;->a(Lcom/android/launcher3/util/a;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method save()V
    .locals 4

    .line 2575
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 2576
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$c;->tJ:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/a;

    iget-object v3, p0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/util/a;->a(Lcom/android/launcher3/util/a;)V

    goto :goto_0

    :cond_0
    return-void
.end method
