.class public Ldef/ayi;
.super Ljava/lang/Object;
.source "GestureLayer.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;
.implements Ldef/aym;


# static fields
.field private static final TAG:Ljava/lang/String; = "GestureLayer"


# instance fields
.field private ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

.field private cod:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/ayn;",
            ">;"
        }
    .end annotation
.end field

.field private coe:Ldef/ayo;

.field private cof:Ldef/ayn;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    .line 44
    iput-object p1, p0, Ldef/ayi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 45
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iput-object p1, p0, Ldef/ayi;->mContext:Landroid/content/Context;

    return-void
.end method

.method private akf()V
    .locals 4

    .line 79
    iget-object v0, p0, Ldef/ayi;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/ayl;->ei(Landroid/content/Context;)Ldef/ayl;

    move-result-object v0

    .line 80
    iget-object v1, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-interface {v0, v1}, Ldef/ayn;->i(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 84
    :cond_0
    iput-object v0, p0, Ldef/ayi;->cof:Ldef/ayn;

    .line 85
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x0

    .line 86
    invoke-interface {v0, v2}, Ldef/ayn;->lv(I)V

    .line 87
    iget-object v3, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v3, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->s(Landroid/view/View;I)V

    .line 88
    iget-object v1, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private akg()V
    .locals 6

    .line 93
    iget-object v0, p0, Ldef/ayi;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_quick_menu_type"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 95
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-interface {v1}, Ldef/ayo;->akE()I

    move-result v1

    if-ne v1, v0, :cond_0

    return-void

    :cond_0
    const-string v1, "mayRegisterQuickMenu"

    .line 98
    invoke-static {v1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    if-eqz v1, :cond_3

    .line 101
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-interface {v1}, Ldef/ayo;->akp()Landroid/view/View;

    move-result-object v1

    .line 102
    iget-object v3, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-interface {v3}, Ldef/ayo;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 103
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v3

    const v4, 0x30016

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_1
    if-eqz v1, :cond_2

    .line 106
    iget-object v3, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v3, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->removeView(Landroid/view/View;)V

    .line 108
    :cond_2
    iget-object v1, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    iget-object v3, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_3
    if-ne v0, v2, :cond_4

    .line 111
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->alk()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    move-result-object v0

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akA()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Ldef/ayi;->coe:Ldef/ayo;

    .line 112
    iget-object v0, p0, Ldef/ayi;->coe:Ldef/ayo;

    iget-object v1, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-interface {v0, v1}, Ldef/ayo;->i(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_5

    return-void

    .line 116
    :cond_5
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Ldef/ayo;->lv(I)V

    .line 117
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Ldef/ayo;->lv(I)V

    .line 118
    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 119
    iget-object v1, p0, Ldef/ayi;->cof:Ldef/ayn;

    if-eqz v1, :cond_6

    iget-object v1, p0, Ldef/ayi;->cof:Ldef/ayn;

    invoke-interface {v1}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_7

    .line 120
    iget-object v2, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    goto :goto_2

    :cond_7
    const/4 v1, -0x1

    :goto_2
    if-lez v1, :cond_8

    .line 122
    iget-object v2, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v2, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->addView(Landroid/view/View;I)V

    goto :goto_3

    .line 124
    :cond_8
    iget-object v1, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->addView(Landroid/view/View;)V

    .line 126
    :goto_3
    iget-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    iget-object v1, p0, Ldef/ayi;->coe:Ldef/ayo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "mayRegisterQuickMenu"

    .line 127
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public akh()Z
    .locals 1

    .line 132
    invoke-virtual {p0}, Ldef/ayi;->aki()Ldef/ayn;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aki()Ldef/ayn;
    .locals 3

    .line 218
    iget-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ayn;

    .line 219
    invoke-interface {v1}, Ldef/ayn;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public akj()Z
    .locals 1

    .line 229
    iget-object v0, p0, Ldef/ayi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jL()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/ayi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->aix()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public bo(Landroid/view/View;)Landroid/view/ViewGroup;
    .locals 2

    .line 49
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    iget-object v1, p0, Ldef/ayi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    .line 50
    iget-object v0, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->addView(Landroid/view/View;)V

    .line 51
    iget-object p1, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    iget-object v0, p0, Ldef/ayi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-virtual {p1, p0, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->a(Ldef/aym;Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    .line 52
    invoke-direct {p0}, Ldef/ayi;->akg()V

    .line 53
    sget-boolean p1, Ldef/ath;->bJv:Z

    if-eqz p1, :cond_0

    .line 54
    invoke-direct {p0}, Ldef/ayi;->akf()V

    .line 56
    :cond_0
    iget-object p1, p0, Ldef/ayi;->coc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    return-object p1
.end method

.method public dL(Z)Z
    .locals 3

    .line 203
    invoke-virtual {p0}, Ldef/ayi;->aki()Ldef/ayn;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 205
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ldef/ayn;->n(IZ)V

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method public i(Landroid/graphics/Rect;)V
    .locals 2

    .line 60
    iget-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ayn;

    .line 61
    invoke-interface {v1, p1}, Ldef/ayn;->i(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public lr(I)Ldef/ayn;
    .locals 4

    .line 177
    iget-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ayn;

    .line 178
    invoke-interface {v1}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public onBackPressed()Z
    .locals 3

    .line 66
    invoke-virtual {p0}, Ldef/ayi;->aki()Ldef/ayn;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {v0}, Ldef/ayn;->kR()Z

    move-result v2

    if-nez v2, :cond_0

    .line 70
    invoke-interface {v0}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v2, v0}, Ldef/ayi;->r(Landroid/view/View;I)V

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method public onDrawerClosed(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 169
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/ayn;

    if-nez v0, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayn;

    invoke-interface {p1}, Ldef/ayn;->onHidden()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 153
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/ayn;

    if-nez v0, :cond_0

    goto :goto_0

    .line 156
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayn;

    invoke-interface {p1}, Ldef/ayn;->agG()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onDrawerSlide(Landroid/view/View;F)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/ayn;

    if-nez v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayn;

    invoke-interface {p1, p2}, Ldef/ayn;->aZ(F)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onDrawerStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 191
    invoke-direct {p0}, Ldef/ayi;->akg()V

    .line 192
    iget-object v0, p0, Ldef/ayi;->cod:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ayn;

    .line 193
    invoke-interface {v1}, Ldef/ayn;->onResume()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public q(Landroid/view/View;I)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 145
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/ayn;

    if-nez v0, :cond_0

    goto :goto_0

    .line 148
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayn;

    invoke-interface {p1, p2}, Ldef/ayn;->show(I)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public r(Landroid/view/View;I)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/ayn;

    if-nez v0, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayn;

    invoke-interface {p1, p2}, Ldef/ayn;->ly(I)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
