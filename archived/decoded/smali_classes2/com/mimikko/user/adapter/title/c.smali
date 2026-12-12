.class public Lcom/mimikko/user/adapter/title/c;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "TitleItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/adapter/title/c$b;,
        Lcom/mimikko/user/adapter/title/c$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/user/adapter/title/c$b;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dlG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dlH:Lcom/mimikko/user/adapter/title/c$a;

.field private dlI:I

.field private dlJ:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/mimikko/user/beans/UserTitle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/mimikko/user/adapter/title/c$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;",
            "Lcom/mimikko/user/adapter/title/c$a;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x3

    .line 42
    iput v0, p0, Lcom/mimikko/user/adapter/title/c;->dlI:I

    .line 43
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    .line 46
    iput-object p1, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    .line 48
    iput-object p4, p0, Lcom/mimikko/user/adapter/title/c;->dlH:Lcom/mimikko/user/adapter/title/c$a;

    .line 49
    iget-object p1, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 51
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    .line 52
    iget-object p3, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    iget-object p2, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private synthetic a(Lcom/mimikko/user/adapter/title/c$b;Landroid/view/View;)V
    .locals 1

    .line 62
    invoke-virtual {p1}, Lcom/mimikko/user/adapter/title/c$b;->getAdapterPosition()I

    move-result p1

    .line 63
    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    .line 64
    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    iget v0, p0, Lcom/mimikko/user/adapter/title/c;->dlI:I

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    iget-object v0, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    .line 65
    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 67
    iget-object p1, p0, Lcom/mimikko/user/adapter/title/c;->dlH:Lcom/mimikko/user/adapter/title/c$a;

    invoke-interface {p1}, Lcom/mimikko/user/adapter/title/c$a;->azt()V

    return-void

    .line 71
    :cond_0
    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    iget-object v0, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 73
    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    iget-object v0, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-interface {p2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 74
    iget-object p1, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/mimikko/user/beans/UserTitle;->setSelectIndex(I)V

    goto :goto_0

    .line 78
    :cond_1
    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    iget-object v0, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object p1, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/mimikko/user/beans/UserTitle;->setSelectIndex(I)V

    .line 82
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/adapter/title/c;->dlH:Lcom/mimikko/user/adapter/title/c$a;

    iget-object p2, p0, Lcom/mimikko/user/adapter/title/c;->dlJ:Ljava/util/Set;

    invoke-interface {p1, p2}, Lcom/mimikko/user/adapter/title/c$a;->f(Ljava/util/Set;)V

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/user/adapter/title/c;->notifyDataSetChanged()V

    return-void
.end method

.method private b(Landroid/widget/CheckBox;)V
    .locals 4

    .line 120
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_title_not_choice:I

    iget-object v2, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$h;->ic_title_choice:I

    iget-object v3, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 122
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 123
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    .line 124
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static synthetic lambda$hENt6D3Zy7cRO_rF0AV6IB7cwgQ(Lcom/mimikko/user/adapter/title/c;Lcom/mimikko/user/adapter/title/c$b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/adapter/title/c;->a(Lcom/mimikko/user/adapter/title/c$b;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/adapter/title/c$b;I)V
    .locals 4

    .line 90
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/adapter/title/c;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    iget-object v2, v2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UserTitle;->getIconUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/mimikko/user/adapter/title/c$b;->dlL:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 91
    iget-object v0, p1, Lcom/mimikko/user/adapter/title/c$b;->dlK:Landroid/widget/CheckBox;

    invoke-direct {p0, v0}, Lcom/mimikko/user/adapter/title/c;->b(Landroid/widget/CheckBox;)V

    .line 92
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    iget-object v0, v0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserTitle;->getSelectIndex()I

    move-result v0

    if-lez v0, :cond_0

    .line 93
    iget-object v0, p1, Lcom/mimikko/user/adapter/title/c$b;->dlK:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 95
    :cond_0
    iget-object v0, p1, Lcom/mimikko/user/adapter/title/c$b;->dlK:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 97
    :goto_0
    iget-object p1, p1, Lcom/mimikko/user/adapter/title/c$b;->dlM:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    iget-object p2, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserTitle;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/c;->dlG:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public o(Landroid/view/ViewGroup;I)Lcom/mimikko/user/adapter/title/c$b;
    .locals 2

    .line 59
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$l;->item_setting_title:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 60
    new-instance p2, Lcom/mimikko/user/adapter/title/c$b;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/user/adapter/title/c$b;-><init>(Lcom/mimikko/user/adapter/title/c;Landroid/view/View;)V

    .line 61
    new-instance v0, Lcom/mimikko/user/adapter/title/-$$Lambda$c$hENt6D3Zy7cRO_rF0AV6IB7cwgQ;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/user/adapter/title/-$$Lambda$c$hENt6D3Zy7cRO_rF0AV6IB7cwgQ;-><init>(Lcom/mimikko/user/adapter/title/c;Lcom/mimikko/user/adapter/title/c$b;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 28
    check-cast p1, Lcom/mimikko/user/adapter/title/c$b;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/adapter/title/c;->a(Lcom/mimikko/user/adapter/title/c$b;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/adapter/title/c;->o(Landroid/view/ViewGroup;I)Lcom/mimikko/user/adapter/title/c$b;

    move-result-object p1

    return-object p1
.end method
