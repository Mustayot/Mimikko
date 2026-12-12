.class Lcom/mimikko/mimikkoui/note/adapter/a$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "NotePaperAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/adapter/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field czk:Landroid/widget/ImageView;

.field final synthetic czl:Lcom/mimikko/mimikkoui/note/adapter/a;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/adapter/a;Landroid/view/View;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a$a;->czl:Lcom/mimikko/mimikkoui/note/adapter/a;

    .line 111
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 112
    sget p1, Ldef/bbe$i;->iv_item_paper:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a$a;->czk:Landroid/widget/ImageView;

    return-void
.end method
