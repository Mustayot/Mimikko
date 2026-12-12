.class Lcom/mimikko/user/function/main/a$a;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "MinePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/main/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/user/function/main/a$b;",
        ">;"
    }
.end annotation


# instance fields
.field cvG:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 579
    sget v0, Lcom/mimikko/user/b$l;->item_mine_page_fun_card:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 580
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/function/main/a$a;->cvG:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/main/a$b;)V
    .locals 1

    .line 585
    sget v0, Lcom/mimikko/user/b$i;->item_title:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 586
    iget v0, p2, Lcom/mimikko/user/function/main/a$b;->bVH:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 587
    iget v0, p2, Lcom/mimikko/user/function/main/a$b;->bVH:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 588
    iget v0, p2, Lcom/mimikko/user/function/main/a$b;->iconResId:I

    if-eqz v0, :cond_0

    .line 589
    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget p2, p2, Lcom/mimikko/user/function/main/a$b;->iconResId:I

    invoke-static {v0, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 v0, 0x0

    .line 590
    invoke-virtual {p1, v0, p2, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 592
    :cond_0
    iget p2, p0, Lcom/mimikko/user/function/main/a$a;->cvG:I

    invoke-static {p1, p2}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 574
    check-cast p2, Lcom/mimikko/user/function/main/a$b;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/main/a$a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/main/a$b;)V

    return-void
.end method
