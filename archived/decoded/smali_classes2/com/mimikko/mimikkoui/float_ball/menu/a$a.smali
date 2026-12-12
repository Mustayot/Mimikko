.class Lcom/mimikko/mimikkoui/float_ball/menu/a$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "FloatMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/float_ball/menu/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field chv:Landroid/widget/ImageView;

.field chw:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 72
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 73
    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$i;->iv_float_window_pic:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->chv:Landroid/widget/ImageView;

    .line 74
    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$i;->tv_float_window_name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/a$a;->chw:Landroid/widget/TextView;

    return-void
.end method
