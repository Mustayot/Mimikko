.class Lcom/mimikko/user/adapter/title/c$b;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "TitleItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/adapter/title/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field dlK:Landroid/widget/CheckBox;

.field dlL:Landroid/widget/ImageView;

.field dlM:Landroid/widget/TextView;

.field final synthetic dlN:Lcom/mimikko/user/adapter/title/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/adapter/title/c;Landroid/view/View;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mimikko/user/adapter/title/c$b;->dlN:Lcom/mimikko/user/adapter/title/c;

    .line 112
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 113
    sget p1, Lcom/mimikko/user/b$i;->title_image:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/user/adapter/title/c$b;->dlL:Landroid/widget/ImageView;

    .line 114
    sget p1, Lcom/mimikko/user/b$i;->title_check:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/mimikko/user/adapter/title/c$b;->dlK:Landroid/widget/CheckBox;

    .line 115
    sget p1, Lcom/mimikko/user/b$i;->title_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/adapter/title/c$b;->dlM:Landroid/widget/TextView;

    return-void
.end method
