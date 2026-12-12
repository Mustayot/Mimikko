.class Lcom/android/launcher3/widget/h$1;
.super Ljava/lang/Object;
.source "WidgetsListAdapter.java"

# interfaces
.implements Lcom/android/launcher3/widget/g$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/widget/h;->tC()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic apw:Lcom/android/launcher3/widget/h;


# direct methods
.method constructor <init>(Lcom/android/launcher3/widget/h;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/launcher3/widget/h$1;->apw:Lcom/android/launcher3/widget/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyDataSetChanged()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/widget/h$1;->apw:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0}, Lcom/android/launcher3/widget/h;->notifyDataSetChanged()V

    return-void
.end method

.method public notifyItemChanged(I)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/android/launcher3/widget/h$1;->apw:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->notifyItemChanged(I)V

    return-void
.end method

.method public notifyItemInserted(I)V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/android/launcher3/widget/h$1;->apw:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->notifyItemInserted(I)V

    return-void
.end method

.method public notifyItemRemoved(I)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/android/launcher3/widget/h$1;->apw:Lcom/android/launcher3/widget/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/h;->notifyItemRemoved(I)V

    return-void
.end method
