.class public Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "CityPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CityPickerActivity"

.field public static final bRJ:Ljava/lang/String; = "picked_city"

.field private static bRK:[Ljava/lang/String; = null

.field public static final bRL:I = 0x6f


# instance fields
.field private bRM:Landroid/widget/ListView;

.field private bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

.field private bRO:Landroid/widget/EditText;

.field private bRP:Landroid/widget/ImageView;

.field private bRQ:Landroid/view/ViewGroup;

.field private bRR:Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;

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

.field private bRV:Ldef/bok;

.field private bRW:Lcom/amap/api/location/a;

.field private mListView:Landroid/widget/ListView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    .line 47
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRK:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private Qz()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRU:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->lv_city_picker_all_city:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 152
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->tv_city_picker_letter_overlay:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 153
    sget v1, Lcom/mimikko/mimikkoui/city_picker/b$h;->layout_city_picker_side_bar:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/zaaach/citypicker/view/SideLetterBar;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    .line 154
    iget-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    invoke-virtual {v1, v0}, Lcom/zaaach/citypicker/view/SideLetterBar;->setOverlay(Landroid/widget/TextView;)V

    .line 156
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->et_search:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRO:Landroid/widget/EditText;

    .line 159
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->empty_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRQ:Landroid/view/ViewGroup;

    .line 160
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->lv_city_picker_search_city:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRT:Ldef/boj;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 164
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->iv_search_clear:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRP:Landroid/widget/ImageView;

    .line 165
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->layout_city_picker_toolbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRR:Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;

    return-void
.end method

.method private ZP()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRU:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 98
    :cond_0
    new-instance v0, Lcom/amap/api/location/a;

    invoke-direct {v0, p0}, Lcom/amap/api/location/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    .line 99
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    .line 100
    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->a(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x1

    .line 101
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->C(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 102
    iget-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v1, v0}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/b;)V

    const/16 v0, 0x6f

    .line 104
    sget-object v1, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRK:[Ljava/lang/String;

    invoke-static {p0, v0, v1}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->gi()V

    :cond_1
    return-void
.end method

.method private ZQ()V
    .locals 2

    .line 133
    new-instance v0, Ldef/bok;

    invoke-direct {v0, p0}, Ldef/bok;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRV:Ldef/bok;

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRV:Ldef/bok;

    invoke-virtual {v0}, Ldef/bok;->aFw()V

    .line 135
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->ZS()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRU:Ljava/util/List;

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRU:Ljava/util/List;

    if-nez v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/city_picker/b$l;->city_pick_db_error:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->finish()V

    return-void

    .line 141
    :cond_0
    new-instance v0, Ldef/boh;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRU:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Ldef/boh;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    .line 142
    new-instance v0, Ldef/boj;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/boj;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRT:Ldef/boj;

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRR:Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$qbpRDb7FHoMleKHiCDnJ0NCTiI8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$qbpRDb7FHoMleKHiCDnJ0NCTiI8;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$sYKypyKGz8-FpjRX6vjeQSMBWuA;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$sYKypyKGz8-FpjRX6vjeQSMBWuA;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRP:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$GhoZ84rviREt-iE5V0hPh0IoIvM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$GhoZ84rviREt-iE5V0hPh0IoIvM;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRN:Lcom/zaaach/citypicker/view/SideLetterBar;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$ByySk-tGk9ScPNq3xFyAuOcToGY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/-$$Lambda$CityPickerActivity$ByySk-tGk9ScPNq3xFyAuOcToGY;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/zaaach/citypicker/view/SideLetterBar;->setOnLetterChangedListener(Lcom/zaaach/citypicker/view/SideLetterBar$a;)V

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Ldef/boh;->a(Ldef/boh$b;)V

    .line 201
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRO:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;-><init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method private ZS()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;"
        }
    .end annotation

    .line 235
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRV:Ldef/bok;

    invoke-virtual {v0}, Ldef/bok;->ZS()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 237
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/boh;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->fa(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aF(Landroid/view/View;)V
    .locals 1

    .line 176
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRO:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 177
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRP:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 178
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRQ:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 179
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    return-void
.end method

.method private synthetic aG(Landroid/view/View;)V
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->finish()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRP:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRQ:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ListView;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRM:Landroid/widget/ListView;

    return-object p0
.end method

.method private synthetic d(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 173
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRT:Ldef/boj;

    invoke-virtual {p1, p3}, Ldef/boj;->qD(I)Ldef/bol;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bol;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->fa(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/bok;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRV:Ldef/bok;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/boj;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRT:Ldef/boj;

    return-object p0
.end method

.method private fa(Ljava/lang/String;)V
    .locals 2

    .line 244
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "picked_city"

    .line 245
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 246
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->setResult(ILandroid/content/Intent;)V

    .line 247
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->finish()V

    return-void
.end method

.method private synthetic fb(Ljava/lang/String;)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    invoke-virtual {v0, p1}, Ldef/boh;->mh(Ljava/lang/String;)I

    move-result p1

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method public static synthetic lambda$ByySk-tGk9ScPNq3xFyAuOcToGY(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->fb(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$GhoZ84rviREt-iE5V0hPh0IoIvM(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->aF(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$qbpRDb7FHoMleKHiCDnJ0NCTiI8(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->aG(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$sYKypyKGz8-FpjRX6vjeQSMBWuA(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->d(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method


# virtual methods
.method e(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    const-string v0, "CityPickerActivity"

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "locationChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    if-eqz v0, :cond_1

    .line 120
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 121
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getCity()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->fW()Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-static {v0, p1}, Ldef/boo;->aw(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    const/16 v1, 0x378

    invoke-virtual {v0, v1, p1}, Ldef/boh;->B(ILjava/lang/String;)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRS:Ldef/boh;

    const/16 v0, 0x29a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ldef/boh;->B(ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method gi()V
    .locals 2

    const-string v0, "CityPickerActivity"

    const-string v1, "startLocation: "

    .line 111
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gi()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 84
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 85
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 86
    sget p1, Lcom/mimikko/mimikkoui/city_picker/b$j;->activity_city_picker:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->setContentView(I)V

    .line 87
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->ZQ()V

    .line 88
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->Qz()V

    .line 89
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->ZR()V

    .line 90
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->ZP()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    if-eqz v0, :cond_0

    .line 255
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gj()V

    .line 256
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->bRW:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->onDestroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 259
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 261
    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 266
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x6f

    if-ne p1, p2, :cond_0

    .line 267
    invoke-static {p3}, Ldef/bhf;->o([I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 268
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->gi()V

    :cond_0
    return-void
.end method
