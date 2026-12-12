.class public Ldef/boh;
.super Landroid/widget/BaseAdapter;
.source "CityListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/boh$b;,
        Ldef/boh$a;
    }
.end annotation


# static fields
.field private static final dCh:I = 0x3


# instance fields
.field private bUh:Landroid/view/LayoutInflater;

.field private dCi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;"
        }
    .end annotation
.end field

.field private dCj:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private dCk:Ldef/boh$b;

.field private dCl:I

.field private dCm:Ljava/lang/String;

.field private em:[Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/16 v0, 0x6f

    .line 34
    iput v0, p0, Ldef/boh;->dCl:I

    .line 38
    iput-object p1, p0, Ldef/boh;->mContext:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Ldef/boh;->dCi:Ljava/util/List;

    .line 40
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/boh;->bUh:Landroid/view/LayoutInflater;

    if-nez p2, :cond_0

    .line 42
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 44
    :cond_0
    new-instance p1, Ldef/bol;

    const-string v0, "\u5b9a\u4f4d"

    const-string v1, "0"

    invoke-direct {p1, v0, v1}, Ldef/bol;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p2, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 45
    new-instance p1, Ldef/bol;

    const-string v1, "\u70ed\u95e8"

    const-string v2, "1"

    invoke-direct {p1, v1, v2}, Ldef/bol;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-interface {p2, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 46
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    .line 47
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Ldef/boh;->dCj:Ljava/util/HashMap;

    .line 48
    new-array v2, p1, [Ljava/lang/String;

    iput-object v2, p0, Ldef/boh;->em:[Ljava/lang/String;

    :goto_0
    if-ge v0, p1, :cond_3

    .line 51
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bol;

    invoke-virtual {v2}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bon;->mk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-lt v0, v1, :cond_1

    add-int/lit8 v3, v0, -0x1

    .line 53
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bol;

    invoke-virtual {v3}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bon;->mk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v3, ""

    .line 54
    :goto_1
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 55
    iget-object v3, p0, Ldef/boh;->dCj:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iget-object v3, p0, Ldef/boh;->em:[Ljava/lang/String;

    aput-object v2, v3, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method static synthetic a(Ldef/boh;)I
    .locals 0

    .line 25
    iget p0, p0, Ldef/boh;->dCl:I

    return p0
.end method

.method static synthetic b(Ldef/boh;)Ldef/boh$b;
    .locals 0

    .line 25
    iget-object p0, p0, Ldef/boh;->dCk:Ldef/boh$b;

    return-object p0
.end method

.method static synthetic c(Ldef/boh;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Ldef/boh;->dCm:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public B(ILjava/lang/String;)V
    .locals 0

    .line 66
    iput p1, p0, Ldef/boh;->dCl:I

    .line 67
    iput-object p2, p0, Ldef/boh;->dCm:Ljava/lang/String;

    .line 68
    invoke-virtual {p0}, Ldef/boh;->notifyDataSetChanged()V

    return-void
.end method

.method public a(Ldef/boh$b;)V
    .locals 0

    .line 198
    iput-object p1, p0, Ldef/boh;->dCk:Ldef/boh$b;

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 93
    iget-object v0, p0, Ldef/boh;->dCi:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/boh;->dCi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Ldef/boh;->qD(I)Ldef/bol;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 109
    invoke-virtual {p0, p1}, Ldef/boh;->getItemViewType(I)I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    if-nez p2, :cond_0

    .line 159
    iget-object p2, p0, Ldef/boh;->bUh:Landroid/view/LayoutInflater;

    sget v0, Lcom/zaaach/citypicker/b$i;->cp_item_city_listview:I

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 160
    new-instance p3, Ldef/boh$a;

    invoke-direct {p3}, Ldef/boh$a;-><init>()V

    .line 161
    sget v0, Lcom/zaaach/citypicker/b$g;->tv_item_city_listview_letter:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ldef/boh$a;->dCq:Landroid/widget/TextView;

    .line 162
    sget v0, Lcom/zaaach/citypicker/b$g;->tv_item_city_listview_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ldef/boh$a;->dCr:Landroid/widget/TextView;

    .line 163
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/boh$a;

    :goto_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    .line 168
    iget-object v2, p0, Ldef/boh;->dCi:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bol;

    invoke-virtual {v2}, Ldef/bol;->getName()Ljava/lang/String;

    move-result-object v2

    .line 169
    iget-object v3, p3, Ldef/boh$a;->dCr:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v3, p0, Ldef/boh;->dCi:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bol;

    invoke-virtual {v3}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bon;->mk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-lt p1, v0, :cond_1

    .line 171
    iget-object v4, p0, Ldef/boh;->dCi:Ljava/util/List;

    sub-int/2addr p1, v0

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bol;

    invoke-virtual {p1}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bon;->mk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    const-string p1, ""

    .line 172
    :goto_1
    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 173
    iget-object p1, p3, Ldef/boh$a;->dCq:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 174
    iget-object p1, p3, Ldef/boh$a;->dCq:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 176
    :cond_2
    iget-object p1, p3, Ldef/boh$a;->dCq:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 178
    :goto_2
    iget-object p1, p3, Ldef/boh$a;->dCr:Landroid/widget/TextView;

    new-instance p3, Ldef/boh$3;

    invoke-direct {p3, p0, v2}, Ldef/boh$3;-><init>(Ldef/boh;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 144
    :pswitch_1
    iget-object p1, p0, Ldef/boh;->bUh:Landroid/view/LayoutInflater;

    sget p2, Lcom/zaaach/citypicker/b$i;->cp_view_hot_city:I

    invoke-virtual {p1, p2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 145
    sget p1, Lcom/zaaach/citypicker/b$g;->gridview_hot_city:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/zaaach/citypicker/view/WrapHeightGridView;

    .line 146
    new-instance p3, Ldef/boi;

    iget-object v0, p0, Ldef/boh;->mContext:Landroid/content/Context;

    invoke-direct {p3, v0}, Ldef/boi;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {p1, p3}, Lcom/zaaach/citypicker/view/WrapHeightGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 148
    new-instance v0, Ldef/boh$2;

    invoke-direct {v0, p0, p3}, Ldef/boh$2;-><init>(Ldef/boh;Ldef/boi;)V

    invoke-virtual {p1, v0}, Lcom/zaaach/citypicker/view/WrapHeightGridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    goto :goto_4

    .line 112
    :pswitch_2
    iget-object p1, p0, Ldef/boh;->bUh:Landroid/view/LayoutInflater;

    sget p2, Lcom/zaaach/citypicker/b$i;->cp_view_locate_city:I

    invoke-virtual {p1, p2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 113
    sget p1, Lcom/zaaach/citypicker/b$g;->layout_locate:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 114
    sget p3, Lcom/zaaach/citypicker/b$g;->tv_located_city:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 115
    iget v0, p0, Ldef/boh;->dCl:I

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_5

    const/16 v1, 0x29a

    if-eq v0, v1, :cond_4

    const/16 v1, 0x378

    if-eq v0, v1, :cond_3

    goto :goto_3

    .line 123
    :cond_3
    iget-object v0, p0, Ldef/boh;->dCm:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 120
    :cond_4
    sget v0, Lcom/zaaach/citypicker/b$k;->cp_located_failed:I

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 117
    :cond_5
    iget-object v0, p0, Ldef/boh;->mContext:Landroid/content/Context;

    sget v1, Lcom/zaaach/citypicker/b$k;->cp_locating:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    :goto_3
    new-instance p3, Ldef/boh$1;

    invoke-direct {p3, p0}, Ldef/boh$1;-><init>(Ldef/boh;)V

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_6
    :goto_4
    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getViewTypeCount()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public mh(Ljava/lang/String;)I
    .locals 1

    .line 77
    iget-object v0, p0, Ldef/boh;->dCj:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    return p1
.end method

.method public qD(I)Ldef/bol;
    .locals 1

    .line 98
    iget-object v0, p0, Ldef/boh;->dCi:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/boh;->dCi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bol;

    :goto_0
    return-object p1
.end method
