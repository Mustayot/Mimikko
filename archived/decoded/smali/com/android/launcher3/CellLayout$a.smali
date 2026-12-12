.class public final Lcom/android/launcher3/CellLayout$a;
.super Lcom/android/launcher3/util/a;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final tF:Landroid/view/View;

.field final tG:J

.field final tH:J


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/android/launcher3/aa;)V
    .locals 2

    .line 2945
    invoke-direct {p0}, Lcom/android/launcher3/util/a;-><init>()V

    .line 2946
    iget v0, p2, Lcom/android/launcher3/aa;->tN:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$a;->tN:I

    .line 2947
    iget v0, p2, Lcom/android/launcher3/aa;->tO:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$a;->tO:I

    .line 2948
    iget v0, p2, Lcom/android/launcher3/aa;->spanX:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$a;->spanX:I

    .line 2949
    iget v0, p2, Lcom/android/launcher3/aa;->spanY:I

    iput v0, p0, Lcom/android/launcher3/CellLayout$a;->spanY:I

    .line 2950
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    .line 2951
    iget-wide v0, p2, Lcom/android/launcher3/aa;->tG:J

    iput-wide v0, p0, Lcom/android/launcher3/CellLayout$a;->tG:J

    .line 2952
    iget-wide p1, p2, Lcom/android/launcher3/aa;->tH:J

    iput-wide p1, p0, Lcom/android/launcher3/CellLayout$a;->tH:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 2957
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cell[view="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    if-nez v1, :cond_0

    const-string v1, "null"

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/CellLayout$a;->tN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/CellLayout$a;->tO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
