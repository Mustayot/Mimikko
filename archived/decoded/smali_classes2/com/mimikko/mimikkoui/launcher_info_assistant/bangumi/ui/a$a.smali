.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "AllBangumPageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/common/bean/a;",
        ">;"
    }
.end annotation


# instance fields
.field private cvo:Ljava/lang/String;

.field private cvp:Ljava/lang/String;

.field private cvq:Landroid/content/res/ColorStateList;

.field final synthetic cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Landroid/content/Context;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    .line 298
    sget p1, Ldef/bak$l;->item_ban_list:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 299
    sget p1, Ldef/bak$o;->bangumi_episode_text:I

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvo:Ljava/lang/String;

    .line 300
    sget p1, Ldef/bak$o;->bangumi_episode_text_all:I

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvp:Ljava/lang/String;

    .line 301
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->co(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/common/bean/a;)V
    .locals 4

    .line 321
    sget v0, Ldef/bak$i;->title:I

    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Ldef/bak$i;->summary:I

    .line 322
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Ldef/bak$i;->episode:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 323
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getStatus()I

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvo:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvp:Ljava/lang/String;

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->Xv()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 323
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 325
    sget v0, Ldef/bak$i;->cover:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Ldef/bak$i;->favorite:I

    .line 326
    invoke-virtual {v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 327
    sget v0, Ldef/bak$i;->favorite:I

    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->Xw()Z

    move-result v1

    if-eqz v1, :cond_1

    sget v1, Ldef/bak$o;->bangumi_follow_text_followed:I

    goto :goto_1

    :cond_1
    sget v1, Ldef/bak$o;->bangumi_follow_text:I

    :goto_1
    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 329
    sget v0, Ldef/bak$i;->favorite:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->Xw()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvq:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_2

    .line 331
    sget v0, Ldef/bak$i;->favorite:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvq:Landroid/content/res/ColorStateList;

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 333
    :cond_2
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getCover()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    .line 334
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/16 v2, 0x64

    .line 333
    invoke-static {p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->e(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 335
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->mContext:Landroid/content/Context;

    sget v2, Ldef/bak$i;->cover:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 3

    .line 306
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    .line 307
    sget v1, Ldef/bak$f;->bangumi_followed:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 308
    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v0}, Ldef/bja;->avh()I

    move-result v0

    invoke-static {v2, v0, v1, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->p(IIII)Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->cvq:Landroid/content/res/ColorStateList;

    .line 311
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 291
    check-cast p2, Lcom/mimikko/common/bean/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/common/bean/a;)V

    return-void
.end method

.method public setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V
    .locals 0

    .line 316
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method
