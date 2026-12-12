.class Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "ServantDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/debug/ServantDebugActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/servant/models/ServantAction;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

.field private textColor:I


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V
    .locals 1

    .line 626
    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    const v0, 0x1090010

    .line 627
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 629
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/mimikko/servant/b$f;->textColorBlackTint_custom:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/servant/b$f;->textColorBlackTint:I

    .line 628
    :goto_0
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->textColor:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/models/ServantAction;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    const v0, 0x1020014

    .line 636
    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckedTextView;

    const/4 v1, 0x0

    .line 637
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/CheckedTextView;->setPadding(IIII)V

    const/4 v1, 0x2

    .line 638
    invoke-virtual {v0, v1}, Landroid/widget/CheckedTextView;->setMaxLines(I)V

    .line 639
    iget v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->textColor:I

    invoke-virtual {v0, v1}, Landroid/widget/CheckedTextView;->setTextColor(I)V

    .line 640
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getLayoutPosition()I

    move-result p1

    if-eqz p1, :cond_0

    .line 641
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantAction;->getId()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantAction;->getCategoryId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/servant/utils/a;->jQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 643
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantAction;->getDoc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 641
    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 644
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iget-object p1, p1, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    goto :goto_0

    .line 646
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iget-object p1, p1, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 647
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantAction;->getDoc()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    .line 622
    check-cast p2, Lcom/mimikko/servant/models/ServantAction;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/models/ServantAction;)V

    return-void
.end method
