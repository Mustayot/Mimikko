.class public Lcom/zaaach/citypicker/CityPickerActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "CityPickerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final bRJ:Ljava/lang/String; = "picked_city"


# instance fields
.field private bRM:Landroid/widget/ListView;

.field private bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

.field private bRS:Ldef/boh;

.field private bRT:Ldef/boj;

.field private bRU:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;"
        }
    .end annotation
.end field

.field private bRW:Lcom/amap/api/location/a;

.field private dCb:Landroid/widget/EditText;

.field private dCc:Landroid/widget/ImageView;

.field private dCd:Landroid/widget/ImageView;

.field private dCe:Landroid/view/ViewGroup;

.field private dCf:Ldef/bok;

.field private mListView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private Qz()V
    .locals 2

    .line 109
    sget v0, Lcom/zaaach/citypicker/b$g;->listview_all_city:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    .line 110
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRS:Ldef/boh;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 112
    sget v0, Lcom/zaaach/citypicker/b$g;->tv_letter_overlay:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 113
    sget v1, Lcom/zaaach/citypicker/b$g;->side_letter_bar:I

    invoke-virtual {p0, v1}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/zaaach/citypicker/view/SideLetterBar;

    iput-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    .line 114
    iget-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    invoke-virtual {v1, v0}, Lcom/zaaach/citypicker/view/SideLetterBar;->setOverlay(Landroid/widget/TextView;)V

    .line 115
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    new-instance v1, Lcom/zaaach/citypicker/CityPickerActivity$3;

    invoke-direct {v1, p0}, Lcom/zaaach/citypicker/CityPickerActivity$3;-><init>(Lcom/zaaach/citypicker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/zaaach/citypicker/view/SideLetterBar;->setOnLetterChangedListener(Lcom/zaaach/citypicker/view/SideLetterBar$a;)V

    .line 123
    sget v0, Lcom/zaaach/citypicker/b$g;->et_search:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCb:Landroid/widget/EditText;

    .line 124
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCb:Landroid/widget/EditText;

    new-instance v1, Lcom/zaaach/citypicker/CityPickerActivity$4;

    invoke-direct {v1, p0}, Lcom/zaaach/citypicker/CityPickerActivity$4;-><init>(Lcom/zaaach/citypicker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 152
    sget v0, Lcom/zaaach/citypicker/b$g;->empty_view:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCe:Landroid/view/ViewGroup;

    .line 153
    sget v0, Lcom/zaaach/citypicker/b$g;->listview_search_result:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    .line 154
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRT:Ldef/boj;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 155
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    new-instance v1, Lcom/zaaach/citypicker/CityPickerActivity$5;

    invoke-direct {v1, p0}, Lcom/zaaach/citypicker/CityPickerActivity$5;-><init>(Lcom/zaaach/citypicker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 162
    sget v0, Lcom/zaaach/citypicker/b$g;->iv_search_clear:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCc:Landroid/widget/ImageView;

    .line 163
    sget v0, Lcom/zaaach/citypicker/b$g;->back:I

    invoke-virtual {p0, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCd:Landroid/widget/ImageView;

    .line 165
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCc:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCd:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private ZP()V
    .locals 2

    .line 63
    new-instance v0, Lcom/amap/api/location/a;

    invoke-direct {v0, p0}, Lcom/amap/api/location/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    .line 64
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    .line 65
    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->a(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x1

    .line 66
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->C(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 67
    iget-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v1, v0}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 68
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    new-instance v1, Lcom/zaaach/citypicker/CityPickerActivity$1;

    invoke-direct {v1, p0}, Lcom/zaaach/citypicker/CityPickerActivity$1;-><init>(Lcom/zaaach/citypicker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/b;)V

    .line 84
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gi()V

    return-void
.end method

.method private ZQ()V
    .locals 2

    .line 88
    new-instance v0, Ldef/bok;

    invoke-direct {v0, p0}, Ldef/bok;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCf:Ldef/bok;

    .line 89
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCf:Ldef/bok;

    invoke-virtual {v0}, Ldef/bok;->aFw()V

    .line 90
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCf:Ldef/bok;

    invoke-virtual {v0}, Ldef/bok;->ZS()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRU:Ljava/util/List;

    .line 91
    new-instance v0, Ldef/boh;

    iget-object v1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRU:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Ldef/boh;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRS:Ldef/boh;

    .line 92
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRS:Ldef/boh;

    new-instance v1, Lcom/zaaach/citypicker/CityPickerActivity$2;

    invoke-direct {v1, p0}, Lcom/zaaach/citypicker/CityPickerActivity$2;-><init>(Lcom/zaaach/citypicker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Ldef/boh;->a(Ldef/boh$b;)V

    .line 105
    new-instance v0, Ldef/boj;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/boj;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRT:Ldef/boj;

    return-void
.end method

.method static synthetic a(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boh;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRS:Ldef/boh;

    return-object p0
.end method

.method static synthetic a(Lcom/zaaach/citypicker/CityPickerActivity;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/zaaach/citypicker/CityPickerActivity;->fa(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/zaaach/citypicker/CityPickerActivity;)Lcom/amap/api/location/a;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    return-object p0
.end method

.method static synthetic c(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ListView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic d(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCc:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic e(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCe:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic f(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ListView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    return-object p0
.end method

.method private fa(Ljava/lang/String;)V
    .locals 2

    .line 170
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "picked_city"

    .line 171
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 172
    invoke-virtual {p0, p1, v0}, Lcom/zaaach/citypicker/CityPickerActivity;->setResult(ILandroid/content/Intent;)V

    .line 173
    invoke-virtual {p0}, Lcom/zaaach/citypicker/CityPickerActivity;->finish()V

    return-void
.end method

.method static synthetic g(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/bok;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCf:Ldef/bok;

    return-object p0
.end method

.method static synthetic h(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boj;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRT:Ldef/boj;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 178
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 179
    sget v0, Lcom/zaaach/citypicker/b$g;->iv_search_clear:I

    if-ne p1, v0, :cond_0

    .line 180
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCb:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 181
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCc:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 182
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->dCe:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 183
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    goto :goto_0

    .line 184
    :cond_0
    sget v0, Lcom/zaaach/citypicker/b$g;->back:I

    if-ne p1, v0, :cond_1

    .line 185
    invoke-virtual {p0}, Lcom/zaaach/citypicker/CityPickerActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    sget p1, Lcom/zaaach/citypicker/b$i;->cp_activity_city_list:I

    invoke-virtual {p0, p1}, Lcom/zaaach/citypicker/CityPickerActivity;->setContentView(I)V

    .line 57
    invoke-direct {p0}, Lcom/zaaach/citypicker/CityPickerActivity;->ZQ()V

    .line 58
    invoke-direct {p0}, Lcom/zaaach/citypicker/CityPickerActivity;->Qz()V

    .line 59
    invoke-direct {p0}, Lcom/zaaach/citypicker/CityPickerActivity;->ZP()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 192
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 193
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gj()V

    return-void
.end method
