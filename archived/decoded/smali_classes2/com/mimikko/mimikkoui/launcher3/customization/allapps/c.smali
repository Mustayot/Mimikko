.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;
.super Lcom/android/launcher3/allapps/e;
.source "MimikkoAlphabeticalAppsList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;
    }
.end annotation


# instance fields
.field private clJ:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/e;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public A(II)V
    .locals 1

    .line 157
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Od:I

    if-eq v0, p1, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Oe:I

    if-ne v0, p2, :cond_0

    goto :goto_0

    .line 162
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Od:I

    .line 163
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Oe:I

    .line 165
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->on()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method protected B(II)V
    .locals 0

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->clJ:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;

    return-void
.end method

.method public ajj()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/allapps/e$b;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    return-object v0
.end method

.method public ajk()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/allapps/e$b;

    .line 74
    iget-object v2, v2, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    return-void
.end method

.method public k(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 132
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/e;

    .line 133
    invoke-virtual {v0}, Lcom/android/launcher3/e;->gL()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qd:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gJ()Lcom/android/launcher3/util/b;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 138
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->ol()V

    return-void
.end method

.method public le(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/allapps/e$a;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ltz p1, :cond_1

    if-gt p1, v0, :cond_1

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/allapps/e$b;

    iget-object v0, v0, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 42
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_0

    .line 43
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qf:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    goto :goto_0

    .line 45
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    add-int/lit8 p1, p1, 0x1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$b;

    iget-object p1, p1, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget p1, p1, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 48
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 36
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "postion is out of bound ! It should be a arrange of [0,mFastScrollerSections.size() - 1]"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public lf(I)Ljava/lang/String;
    .locals 1

    if-ltz p1, :cond_1

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$b;

    iget-object p1, p1, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public lg(I)Lcom/android/launcher3/allapps/e$b;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$b;

    return-object p1
.end method

.method protected oo()V
    .locals 1

    .line 143
    invoke-super {p0}, Lcom/android/launcher3/allapps/e;->oo()V

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->clJ:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->clJ:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;->refresh()V

    :cond_0
    return-void
.end method

.method protected oq()V
    .locals 8

    .line 81
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Od:I

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v0, 0x0

    const/4 v2, -0x1

    .line 88
    :goto_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 89
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->le(I)Ljava/util/List;

    move-result-object v3

    .line 92
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/allapps/e$a;

    .line 93
    iput v1, v6, Lcom/android/launcher3/allapps/e$a;->Qs:I

    .line 95
    iget v7, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Od:I

    rem-int v7, v2, v7

    if-nez v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    .line 99
    :cond_0
    iput v4, v6, Lcom/android/launcher3/allapps/e$a;->Qs:I

    .line 100
    iput v5, v6, Lcom/android/launcher3/allapps/e$a;->Qt:I

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    move v2, v4

    goto :goto_0

    .line 107
    :cond_2
    iput v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qo:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 110
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 112
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->Qg:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/allapps/e$b;

    .line 113
    iget-object v5, v4, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    .line 114
    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v5}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v5

    if-nez v5, :cond_3

    .line 115
    iput v2, v4, Lcom/android/launcher3/allapps/e$b;->Qx:F

    goto :goto_2

    .line 118
    :cond_3
    iput v3, v4, Lcom/android/launcher3/allapps/e$b;->Qx:F

    add-float/2addr v3, v0

    goto :goto_2

    :cond_4
    return-void
.end method
