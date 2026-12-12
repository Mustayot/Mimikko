.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "BangumiSearchActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;


# annotations
.annotation build Ldef/ff;
    path = "/bangumi/search"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BangumiSearchActivity"

.field private static final cjg:I = 0xa

.field public static final cvI:I = 0xa


# instance fields
.field private ciP:Landroid/widget/EditText;

.field private cjd:Ljava/lang/String;

.field private cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

.field private cvK:Ldef/bal;

.field private cvL:Landroid/view/ViewGroup;

.field private cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

.field private cvN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cvO:Z

.field private cvP:Landroid/view/ViewGroup;

.field private cvQ:Lcom/google/android/flexbox/FlexboxLayout;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvO:Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Landroid/widget/EditText;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Ljava/util/List;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->aX(Ljava/util/List;)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->finish()V

    return-void
.end method

.method private aX(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvQ:Lcom/google/android/flexbox/FlexboxLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_1

    .line 177
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 178
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->gH(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvQ:Lcom/google/android/flexbox/FlexboxLayout;

    invoke-virtual {v1, v0}, Lcom/google/android/flexbox/FlexboxLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private synthetic acc()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aut()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->A(Ljava/lang/String;I)V

    return-void
.end method

.method private ahJ()V
    .locals 3

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    .line 250
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ani()V

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 252
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->removeHeaderView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 254
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    .line 255
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvQ:Lcom/google/android/flexbox/FlexboxLayout;

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 259
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->clearAll()V

    .line 260
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->showLoading()V

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->A(Ljava/lang/String;I)V

    .line 262
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 265
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 266
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 268
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cjd:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 270
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x1

    if-le v0, v1, :cond_2

    .line 271
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 273
    :cond_2
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvO:Z

    :cond_3
    return-void
.end method

.method private ahL()V
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private ang()Z
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private ani()V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    if-nez v0, :cond_0

    return-void

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->setVisibility(I)V

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 236
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahJ()V

    return-void
.end method

.method private synthetic b(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 166
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 168
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahJ()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Ljava/util/List;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Lcom/mimikko/common/ui/search_history/SearchHistoryView;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ani()V

    return-void
.end method

.method private synthetic f(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 128
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->anh()V

    goto :goto_0

    .line 130
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ani()V

    :goto_0
    return-void
.end method

.method private gH(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 154
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bak$l;->item_ban_hot_key_text:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvQ:Lcom/google/android/flexbox/FlexboxLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 156
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 158
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 159
    new-instance v1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 161
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    const/high16 v2, 0x40c00000    # 6.0f

    .line 162
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    .line 163
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    .line 165
    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$GTErmzlSmr6vYlJdxFgBUAKPxEU;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$GTErmzlSmr6vYlJdxFgBUAKPxEU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private synthetic gI(Ljava/lang/String;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahJ()V

    return-void
.end method

.method public static synthetic lambda$5My_Vb4jXB7Ul8QF3bw-_p3HouM(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahJ()V

    return-void
.end method

.method public static synthetic lambda$8gmTAIdgNrpDhrCjK3-rymXnqQo(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$GTErmzlSmr6vYlJdxFgBUAKPxEU(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->b(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$SYyUbKMYAyWOZGLDvM9wQxAdeWo(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$oz7E4DxHt-sesVHL1BVCp8NAADM(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->gI(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$pCAvgvQ1kobFjUT-dZJtFmH8xqA(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->f(Landroid/view/View;Z)V

    return-void
.end method


# virtual methods
.method public A(Ljava/lang/String;I)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvK:Ldef/bal;

    const/16 v1, 0xa

    invoke-interface {v0, p1, p2, v1}, Ldef/bal;->f(Ljava/lang/String;II)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;

    invoke-direct {p2, p0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/content/Context;)V

    .line 299
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->agL()Ldef/bnu;

    move-result-object v0

    .line 278
    invoke-static {p1, p2, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 72
    sget v0, Ldef/bak$l;->common_search_toolbar_white:I

    return v0
.end method

.method public abY()V
    .locals 5

    .line 77
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->getSearchEditText()Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    .line 80
    sget v0, Ldef/bak$i;->main:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvL:Landroid/view/ViewGroup;

    .line 82
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 83
    sget v1, Ldef/bak$i;->recycler_view:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 84
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 85
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Ldef/bgm;

    sget v3, Ldef/bak$g;->bangumi_list_padding_item_h:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    sget v4, Ldef/bak$g;->bangumi_list_padding_item_v:I

    .line 86
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Ldef/bgm;-><init>(II)V

    .line 85
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 87
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    sget v2, Ldef/bak$g;->bangumi_list_padding_h:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    sget v3, Ldef/bak$g;->bangumi_list_padding_item_v:I

    .line 88
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    sget v4, Ldef/bak$g;->bangumi_list_padding_h:I

    .line 89
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    const/4 v4, 0x0

    .line 87
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/support/v7/widget/RecyclerView;->setPadding(IIII)V

    .line 90
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/g;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$5My_Vb4jXB7Ul8QF3bw-_p3HouM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$5My_Vb4jXB7Ul8QF3bw-_p3HouM;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$8gmTAIdgNrpDhrCjK3-rymXnqQo;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$8gmTAIdgNrpDhrCjK3-rymXnqQo;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->setOnLoadMoreListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;Landroid/support/v7/widget/RecyclerView;)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 97
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bak$l;->item_hot_history_keys:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->flex_box:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvQ:Lcom/google/android/flexbox/FlexboxLayout;

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->setHeaderView(Landroid/view/View;)I

    .line 103
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahL()V

    .line 105
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bal;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bal;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvK:Ldef/bal;

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eK(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public aca()V
    .locals 3

    .line 137
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvK:Ldef/bal;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-interface {v0, v1, v2}, Ldef/bal;->bz(II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;

    invoke-direct {v1, p0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/content/Context;)V

    .line 150
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 138
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 120
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$SYyUbKMYAyWOZGLDvM9wQxAdeWo;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$SYyUbKMYAyWOZGLDvM9wQxAdeWo;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setCancelOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$oz7E4DxHt-sesVHL1BVCp8NAADM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$oz7E4DxHt-sesVHL1BVCp8NAADM;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setSearchActionListener(Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar$a;)V

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ciP:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$pCAvgvQ1kobFjUT-dZJtFmH8xqA;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$BangumiSearchActivity$pCAvgvQ1kobFjUT-dZJtFmH8xqA;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public ahK()V
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aut()I

    move-result v0

    if-lez v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->loadMoreFail()V

    goto :goto_0

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->auu()V

    :goto_0
    return-void
.end method

.method public anh()V
    .locals 5

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    if-nez v0, :cond_1

    .line 192
    new-instance v0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    invoke-direct {v0, p0}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    .line 193
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvL:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->setOnItemClickListener(Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;)V

    .line 216
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->setHistory(Ljava/util/List;)V

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvM:Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->setVisibility(I)V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    if-eqz v0, :cond_2

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvP:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 222
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    goto :goto_0

    .line 224
    :cond_3
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ani()V

    :goto_0
    return-void
.end method

.method public ar(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public dt(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 318
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->loadMoreComplete()V

    goto :goto_0

    .line 319
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aut()I

    move-result p1

    if-nez p1, :cond_1

    .line 320
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->auv()V

    goto :goto_0

    .line 322
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->loadMoreEnd()V

    :goto_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 67
    sget v0, Ldef/bak$l;->activity_bangumi_search:I

    return v0
.end method

.method public onBackPressed()V
    .locals 1

    .line 111
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ang()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ani()V

    goto :goto_0

    .line 114
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 241
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvO:Z

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvN:Ljava/util/List;

    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->h(Landroid/content/Context;Ljava/util/List;)V

    .line 245
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 335
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/a;

    if-nez p1, :cond_0

    return-void

    .line 339
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getSource()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
