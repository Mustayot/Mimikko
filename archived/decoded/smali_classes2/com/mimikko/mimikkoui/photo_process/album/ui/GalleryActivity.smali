.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "GalleryActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AlbumGallery"

.field public static cFs:Lcom/mimikko/mimikkoui/photo_process/album/a; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static cFt:Lcom/mimikko/mimikkoui/photo_process/album/a; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final cGx:I = 0x1


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private cEm:Z

.field private cEn:I

.field private cFG:Landroid/view/MenuItem;

.field private cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private cGi:Landroid/support/v7/widget/AppCompatCheckBox;

.field private cGy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cGz:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private dx:I

.field private mRequestCode:I

.field private mToolbar:Landroid/support/v7/widget/Toolbar;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 166
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Landroid/support/v7/widget/AppCompatCheckBox;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mS(I)V

    return-void
.end method

.method private aqM()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getNavigationBarColor()I

    move-result v0

    .line 127
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEn:I

    invoke-static {v0, v1}, Ldef/bcv;->bH(II)I

    move-result v0

    .line 129
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->e(Landroid/app/Activity;I)V

    .line 131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 133
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEm:Z

    if-nez v0, :cond_0

    .line 134
    sget v0, Ldef/bbg$h;->bottom_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqr()Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/AppCompatCheckBox;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method private aqO()V
    .locals 3

    .line 274
    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 275
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_title_permission_failed:I

    .line 276
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_permission_storage_failed_hint:I

    .line 277
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_dialog_sure:I

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$3;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity$3;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)V

    .line 278
    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method

.method private aqV()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 155
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 160
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private aqW()I
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGz:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 181
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private aqX()V
    .locals 4

    .line 293
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_2

    .line 294
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 295
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGz:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 296
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 298
    :cond_1
    sget-object v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mRequestCode:I

    invoke-interface {v1, v2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_2
    const/4 v0, -0x1

    .line 300
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->setResult(I)V

    .line 301
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->finish()V

    return-void
.end method

.method private aqY()V
    .locals 3

    .line 305
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 306
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mRequestCode:I

    const-string v2, "User canceled."

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 307
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->setResult(I)V

    .line 308
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->finish()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    return p1
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/List;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Ljava/util/Map;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGz:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)I
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqW()I

    move-result p0

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)Landroid/support/v7/widget/Toolbar;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqY()V

    return-void
.end method

.method private mP(I)V
    .locals 2

    .line 223
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 224
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 228
    invoke-static {p0, v0}, Ldef/bcx;->c(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 230
    array-length v1, v0

    if-nez v1, :cond_0

    .line 231
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mQ(I)V

    goto :goto_0

    .line 233
    :cond_0
    invoke-static {p0, v0, p1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 239
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mQ(I)V

    :goto_0
    return-void
.end method

.method private mQ(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    new-instance p1, Ldef/bcu;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-direct {p1, p0, v0}, Ldef/bcu;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 251
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 252
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    invoke-interface {p1, v0}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :goto_0
    return-void
.end method

.method private mS(I)V
    .locals 2

    .line 190
    sget v0, Ldef/bbg$n;->album_menu_finish:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 192
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFG:Landroid/view/MenuItem;

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    .line 289
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqY()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 81
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 82
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->W(Landroid/app/Activity;)V

    .line 83
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c;->getLocale()Ljava/util/Locale;

    move-result-object p1

    .line 84
    invoke-static {p0, p1}, Ldef/bcv;->a(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;

    .line 85
    sget p1, Ldef/bbg$k;->album_activity_preview:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->setContentView(I)V

    .line 87
    sget p1, Ldef/bbg$h;->toolbar:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/Toolbar;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->setSupportActionBar(Landroid/support/v7/widget/Toolbar;)V

    .line 90
    sget p1, Ldef/bbg$h;->view_pager:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->bYc:Landroid/support/v4/view/ViewPager;

    .line 91
    sget p1, Ldef/bbg$h;->cb_album_check:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    .line 93
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "KEY_INPUT_REQUEST_CODE"

    const/4 v1, 0x0

    .line 94
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mRequestCode:I

    const-string v0, "KEY_INPUT_WIDGET"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const-string v0, "KEY_INPUT_CHECKED_LIST"

    .line 96
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    const-string v0, "KEY_INPUT_CURRENT_POSITION"

    .line 97
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    const-string v0, "KEY_INPUT_GALLERY_CHECKABLE"

    const/4 v1, 0x1

    .line 98
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEm:Z

    const-string v0, "KEY_INPUT_NAVIGATION_ALPHA"

    const/16 v2, 0x50

    .line 99
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEn:I

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    if-nez p1, :cond_0

    const-string p1, "AlbumGallery"

    const-string v0, "Parameter error."

    .line 102
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "The checkedList can be null."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqY()V

    goto :goto_2

    .line 105
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_3

    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_1

    goto :goto_1

    .line 111
    :cond_1
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGz:Ljava/util/Map;

    .line 112
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 113
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGz:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 115
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqM()V

    .line 116
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqV()V

    .line 118
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mP(I)V

    goto :goto_2

    :cond_3
    :goto_1
    const-string p1, "AlbumGallery"

    const-string v0, "Parameter error."

    .line 106
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The currentPosition is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->dx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", the checkedList.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cGy:Ljava/util/List;

    .line 108
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-static {p1, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqY()V

    :goto_2
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 197
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Ldef/bbg$l;->album_menu_preview:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 198
    sget v0, Ldef/bbg$h;->album_menu_finish:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFG:Landroid/view/MenuItem;

    .line 199
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cEm:Z

    if-nez p1, :cond_0

    .line 200
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFG:Landroid/view/MenuItem;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 202
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqW()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mS(I)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 313
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 314
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 315
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .line 208
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 209
    sget v0, Ldef/bbg$h;->album_menu_finish:I

    if-ne p1, v0, :cond_0

    .line 210
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqX()V

    goto :goto_0

    :cond_0
    const v0, 0x102002c

    if-ne p1, v0, :cond_1

    .line 212
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqY()V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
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

    .line 260
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 263
    :cond_0
    invoke-static {p3}, Ldef/bcx;->r([I)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->mQ(I)V

    goto :goto_0

    .line 264
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity;->aqO()V

    :goto_0
    return-void
.end method
