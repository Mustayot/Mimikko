.class Lcom/mimikko/mimikkoui/note/adapter/a$c;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "NotePaperAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/adapter/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic czl:Lcom/mimikko/mimikkoui/note/adapter/a;

.field czm:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/adapter/a;Landroid/view/View;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a$c;->czl:Lcom/mimikko/mimikkoui/note/adapter/a;

    .line 121
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 122
    sget p1, Ldef/bbe$i;->tv_note_paper_more:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/a$c;->czm:Landroid/widget/TextView;

    return-void
.end method
