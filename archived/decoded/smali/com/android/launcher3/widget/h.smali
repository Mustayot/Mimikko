.class public Lcom/android/launcher3/widget/h;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "WidgetsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/widget/h$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/android/launcher3/widget/i;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetsListAdapter"


# instance fields
.field private final OL:Landroid/view/View$OnClickListener;

.field private final OM:Landroid/view/View$OnLongClickListener;

.field private final Qm:Lcom/android/launcher3/compat/a;

.field private final aoS:Lcom/android/launcher3/bh;

.field private final aps:I

.field private apt:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/widget/f;",
            ">;"
        }
    .end annotation
.end field

.field private final apu:Lcom/android/launcher3/widget/g;

.field private final apv:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

.field private final context:Landroid/content/Context;

.field private final mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/LayoutInflater;Lcom/android/launcher3/bh;Lcom/android/launcher3/compat/a;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;Lcom/android/launcher3/widget/g;)V
    .locals 1

    .line 77
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    .line 78
    iput-object p2, p0, Lcom/android/launcher3/widget/h;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 79
    iput-object p3, p0, Lcom/android/launcher3/widget/h;->aoS:Lcom/android/launcher3/bh;

    .line 80
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    .line 81
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p3

    iget-object p3, p3, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-direct {p2, p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;)V

    iput-object p2, p0, Lcom/android/launcher3/widget/h;->apv:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    .line 82
    iput-object p4, p0, Lcom/android/launcher3/widget/h;->Qm:Lcom/android/launcher3/compat/a;

    .line 83
    iput-object p5, p0, Lcom/android/launcher3/widget/h;->OL:Landroid/view/View$OnClickListener;

    .line 84
    iput-object p6, p0, Lcom/android/launcher3/widget/h;->OM:Landroid/view/View$OnLongClickListener;

    .line 85
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$g;->widget_section_indent:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/widget/h;->aps:I

    .line 86
    iput-object p7, p0, Lcom/android/launcher3/widget/h;->apu:Lcom/android/launcher3/widget/g;

    .line 87
    iput-object p1, p0, Lcom/android/launcher3/widget/h;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/widget/i;)V
    .locals 3

    .line 263
    iget-object v0, p1, Lcom/android/launcher3/widget/i;->apy:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 265
    iget-object v2, p1, Lcom/android/launcher3/widget/i;->apy:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/widget/WidgetCell;

    .line 266
    invoke-virtual {v2}, Lcom/android/launcher3/widget/WidgetCell;->clear()V

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/widget/i;I)V
    .locals 8

    .line 192
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/widget/f;

    .line 193
    iget-object v0, p2, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    .line 195
    iget-object v1, p1, Lcom/android/launcher3/widget/i;->apy:Landroid/view/ViewGroup;

    .line 204
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 205
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-le v2, v3, :cond_1

    :goto_0
    if-ge v3, v2, :cond_2

    and-int/lit8 v6, v3, 0x1

    if-ne v6, v4, :cond_0

    .line 211
    iget-object v6, p0, Lcom/android/launcher3/widget/h;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v7, Lcom/android/launcher3/ba$m;->widget_list_divider:I

    invoke-virtual {v6, v7, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    .line 214
    :cond_0
    iget-object v6, p0, Lcom/android/launcher3/widget/h;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v7, Lcom/android/launcher3/ba$m;->widget_cell:I

    invoke-virtual {v6, v7, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/widget/WidgetCell;

    .line 218
    iget-object v7, p0, Lcom/android/launcher3/widget/h;->OL:Landroid/view/View$OnClickListener;

    invoke-virtual {v6, v7}, Lcom/android/launcher3/widget/WidgetCell;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v7, p0, Lcom/android/launcher3/widget/h;->OM:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v6, v7}, Lcom/android/launcher3/widget/WidgetCell;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 220
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-ge v2, v3, :cond_2

    :goto_2
    if-ge v2, v3, :cond_2

    .line 225
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 230
    :cond_2
    iget-object p1, p1, Lcom/android/launcher3/widget/i;->apz:Lcom/android/launcher3/BubbleTextView;

    iget-object p2, p2, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/model/l;)V

    const/4 p1, 0x0

    .line 233
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_4

    mul-int/lit8 p2, p1, 0x2

    .line 234
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/widget/WidgetCell;

    .line 235
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/p;

    iget-object v4, p0, Lcom/android/launcher3/widget/h;->aoS:Lcom/android/launcher3/bh;

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/widget/WidgetCell;->a(Lcom/android/launcher3/model/p;Lcom/android/launcher3/bh;)V

    .line 236
    invoke-virtual {v2}, Lcom/android/launcher3/widget/WidgetCell;->pF()V

    .line 237
    invoke-virtual {v2, v5}, Lcom/android/launcher3/widget/WidgetCell;->setVisibility(I)V

    if-lez p1, :cond_3

    add-int/lit8 p2, p2, -0x1

    .line 240
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method public b(Lcom/android/launcher3/widget/i;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public bN(I)Ljava/lang/String;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/widget/f;

    iget-object p1, p1, Lcom/android/launcher3/widget/f;->apf:Ljava/lang/String;

    return-object p1
.end method

.method public c(Landroid/view/ViewGroup;I)Lcom/android/launcher3/widget/i;
    .locals 3

    .line 251
    iget-object p2, p0, Lcom/android/launcher3/widget/h;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->widgets_list_row_view:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 256
    sget p2, Lcom/android/launcher3/ba$j;->widgets_cell_list:I

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iget v0, p0, Lcom/android/launcher3/widget/h;->aps:I

    const/4 v2, 0x1

    invoke-virtual {p2, v0, v1, v2, v1}, Landroid/view/View;->setPaddingRelative(IIII)V

    .line 258
    new-instance p2, Lcom/android/launcher3/widget/i;

    invoke-direct {p2, p1}, Lcom/android/launcher3/widget/i;-><init>(Landroid/view/ViewGroup;)V

    return-object p2
.end method

.method public f(Lcom/android/launcher3/util/u;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/u;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/widget/f;

    .line 175
    iget-object v3, v1, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object v3, v3, Lcom/android/launcher3/model/l;->packageName:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v1, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 178
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 179
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 180
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/p;

    iget-object v3, v3, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    iget-object v4, p1, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    invoke-virtual {v3, v4}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 181
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 184
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    move-object v0, v2

    :cond_3
    return-object v0

    :cond_4
    return-object v2
.end method

.method public getItemCount()I
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method protected om()Z
    .locals 3

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 153
    sget-object v1, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 154
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    if-eq v1, v2, :cond_1

    .line 155
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 156
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TW"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 157
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 56
    check-cast p1, Lcom/android/launcher3/widget/i;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/widget/h;->a(Lcom/android/launcher3/widget/i;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 56
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/widget/h;->c(Landroid/view/ViewGroup;I)Lcom/android/launcher3/widget/i;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onFailedToRecycleView(Landroid/support/v7/widget/RecyclerView$ViewHolder;)Z
    .locals 0

    .line 56
    check-cast p1, Lcom/android/launcher3/widget/i;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/h;->b(Lcom/android/launcher3/widget/i;)Z

    move-result p1

    return p1
.end method

.method public synthetic onViewRecycled(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 56
    check-cast p1, Lcom/android/launcher3/widget/i;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/h;->a(Lcom/android/launcher3/widget/i;)V

    return-void
.end method

.method public setWidgets(Lcom/android/launcher3/util/r;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/model/l;",
            "Lcom/android/launcher3/model/p;",
            ">;)V"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    new-instance v1, Lcom/android/launcher3/widget/e;

    invoke-direct {v1}, Lcom/android/launcher3/widget/e;-><init>()V

    .line 121
    invoke-virtual {p0}, Lcom/android/launcher3/widget/h;->om()Z

    move-result v2

    .line 122
    invoke-virtual {p1}, Lcom/android/launcher3/util/r;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 123
    new-instance v4, Lcom/android/launcher3/widget/f;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/model/l;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-direct {v4, v5, v3}, Lcom/android/launcher3/widget/f;-><init>(Lcom/android/launcher3/model/l;Ljava/util/List;)V

    .line 126
    iget-object v3, p0, Lcom/android/launcher3/widget/h;->Qm:Lcom/android/launcher3/compat/a;

    iget-object v5, v4, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object v5, v5, Lcom/android/launcher3/model/l;->title:Ljava/lang/CharSequence;

    invoke-virtual {v3, v5, v2}, Lcom/android/launcher3/compat/a;->b(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/android/launcher3/widget/f;->apf:Ljava/lang/String;

    .line 127
    iget-object v3, v4, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    invoke-static {v3, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 128
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 130
    :cond_0
    new-instance p1, Lcom/android/launcher3/widget/h$a;

    invoke-direct {p1}, Lcom/android/launcher3/widget/h$a;-><init>()V

    .line 131
    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 133
    iget-object v1, p0, Lcom/android/launcher3/widget/h;->apv:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->lO(I)Ljava/util/List;

    move-result-object v1

    .line 138
    :try_start_0
    iget-object v3, p0, Lcom/android/launcher3/widget/h;->apu:Lcom/android/launcher3/widget/g;

    iget-object v4, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-virtual {v3, v4, v0, p1}, Lcom/android/launcher3/widget/g;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/android/launcher3/widget/h$a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 140
    :catch_0
    iput-object v0, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    .line 143
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_1

    .line 144
    iget-object p1, p0, Lcom/android/launcher3/widget/h;->apt:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public tC()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/android/launcher3/widget/h;->apu:Lcom/android/launcher3/widget/g;

    new-instance v1, Lcom/android/launcher3/widget/h$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/widget/h$1;-><init>(Lcom/android/launcher3/widget/h;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/widget/g;->a(Lcom/android/launcher3/widget/g$a;)V

    return-void
.end method
