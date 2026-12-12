.class Lcom/android/launcher3/CellLayout$e$a;
.super Ljava/lang/Object;
.source "CellLayout.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout$e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroid/view/View;",
        ">;"
    }
.end annotation


# instance fields
.field uy:I

.field final synthetic uz:Lcom/android/launcher3/CellLayout$e;


# direct methods
.method constructor <init>(Lcom/android/launcher3/CellLayout$e;)V
    .locals 0

    .line 1647
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e$a;->uz:Lcom/android/launcher3/CellLayout$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1648
    iput p1, p0, Lcom/android/launcher3/CellLayout$e$a;->uy:I

    return-void
.end method


# virtual methods
.method public compare(Landroid/view/View;Landroid/view/View;)I
    .locals 2

    .line 1650
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e$a;->uz:Lcom/android/launcher3/CellLayout$e;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/util/a;

    .line 1651
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e$a;->uz:Lcom/android/launcher3/CellLayout$e;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/util/a;

    .line 1652
    iget v0, p0, Lcom/android/launcher3/CellLayout$e$a;->uy:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    .line 1661
    iget p1, p1, Lcom/android/launcher3/util/a;->tO:I

    iget p2, p2, Lcom/android/launcher3/util/a;->tO:I

    sub-int/2addr p1, p2

    return p1

    .line 1658
    :pswitch_0
    iget v0, p2, Lcom/android/launcher3/util/a;->tO:I

    iget p2, p2, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v0, p2

    iget p2, p1, Lcom/android/launcher3/util/a;->tO:I

    iget p1, p1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr p2, p1

    sub-int/2addr v0, p2

    return v0

    .line 1654
    :pswitch_1
    iget v0, p2, Lcom/android/launcher3/util/a;->tN:I

    iget p2, p2, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v0, p2

    iget p2, p1, Lcom/android/launcher3/util/a;->tN:I

    iget p1, p1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr p2, p1

    sub-int/2addr v0, p2

    return v0

    .line 1656
    :cond_0
    iget p1, p1, Lcom/android/launcher3/util/a;->tN:I

    iget p2, p2, Lcom/android/launcher3/util/a;->tN:I

    sub-int/2addr p1, p2

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1647
    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/CellLayout$e$a;->compare(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    return p1
.end method
