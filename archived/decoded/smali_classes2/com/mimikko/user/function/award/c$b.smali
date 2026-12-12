.class Lcom/mimikko/user/function/award/c$b;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "RewardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/award/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field chw:Landroid/widget/TextView;

.field dms:Landroid/support/v7/widget/AppCompatImageView;

.field final synthetic dmt:Lcom/mimikko/user/function/award/c;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/award/c;Landroid/view/View;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mimikko/user/function/award/c$b;->dmt:Lcom/mimikko/user/function/award/c;

    .line 99
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 100
    sget p1, Lcom/mimikko/user/b$i;->tv_reward_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/function/award/c$b;->chw:Landroid/widget/TextView;

    .line 101
    sget p1, Lcom/mimikko/user/b$i;->iv_reward_icon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/mimikko/user/function/award/c$b;->dms:Landroid/support/v7/widget/AppCompatImageView;

    return-void
.end method
