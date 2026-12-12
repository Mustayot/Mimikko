.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "GalleryAlbumActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AlbumGallery"

.field public static cFs:Lcom/mimikko/mimikkoui/photo_process/album/a; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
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

.field private cDV:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private cEm:Z

.field private cEn:I

.field private cFG:Landroid/view/MenuItem;

.field private cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private cGh:Landroid/widget/TextView;

.field private cGi:Landroid/support/v7/widget/AppCompatCheckBox;

.field private cGz:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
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

    .line 57
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 169
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/support/v7/widget/AppCompatCheckBox;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mS(I)V

    return-void
.end method

.method private aqM()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getNavigationBarColor()I

    move-result v0

    .line 130
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEn:I

    invoke-static {v0, v1}, Ldef/bcv;->bH(II)I

    move-result v0

    .line 132
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->e(Landroid/app/Activity;I)V

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 136
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEm:Z

    if-nez v0, :cond_0

    .line 137
    sget v0, Ldef/bbg$h;->bottom_root:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqr()Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/AppCompatCheckBox;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method private aqO()V
    .locals 3

    .line 285
    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 286
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_title_permission_failed:I

    .line 287
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_permission_storage_failed_hint:I

    .line 288
    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldef/bbg$n;->album_dialog_sure:I

    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$3;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity$3;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)V

    .line 289
    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    .line 295
    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method

.method private aqV()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    goto :goto_0

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 163
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private aqW()I
    .locals 3

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGz:Ljava/util/Map;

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

    .line 192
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

    .line 304
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_2

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 306
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGz:Ljava/util/Map;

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

    .line 307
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

    .line 309
    :cond_1
    sget-object v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mRequestCode:I

    invoke-interface {v1, v2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_2
    const/4 v0, -0x1

    .line 311
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->setResult(I)V

    .line 312
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->finish()V

    return-void
.end method

.method private aqY()V
    .locals 3

    .line 316
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    if-eqz v0, :cond_0

    .line 317
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mRequestCode:I

    const-string v2, "User canceled."

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/a;->onAction(ILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 318
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->setResult(I)V

    .line 319
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->finish()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;I)I
    .locals 0

    .line 57
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    return p1
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Ljava/util/Map;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGz:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)I
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqW()I

    move-result p0

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/support/v7/widget/Toolbar;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGh:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqY()V

    return-void
.end method

.method private mP(I)V
    .locals 2

    .line 234
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 235
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-static {p0, v0}, Ldef/bcx;->c(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 241
    array-length v1, v0

    if-nez v1, :cond_0

    .line 242
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mQ(I)V

    goto :goto_0

    .line 244
    :cond_0
    invoke-static {p0, v0, p1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 250
    :cond_1
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mQ(I)V

    :goto_0
    return-void
.end method

.method private mQ(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 260
    :cond_0
    new-instance p1, Ldef/bcr;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0}, Ldef/bcr;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 263
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGA:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    invoke-interface {p1, v0}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :goto_0
    return-void
.end method

.method private mS(I)V
    .locals 2

    .line 201
    sget v0, Ldef/bbg$n;->album_menu_finish:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFG:Landroid/view/MenuItem;

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    .line 300
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqY()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 83
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 84
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/a;->W(Landroid/app/Activity;)V

    .line 85
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c;->getLocale()Ljava/util/Locale;

    move-result-object p1

    .line 86
    invoke-static {p0, p1}, Ldef/bcv;->a(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;

    .line 87
    sget p1, Ldef/bbg$k;->album_activity_preview:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->setContentView(I)V

    .line 89
    sget p1, Ldef/bbg$h;->toolbar:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/Toolbar;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->setSupportActionBar(Landroid/support/v7/widget/Toolbar;)V

    .line 92
    sget p1, Ldef/bbg$h;->view_pager:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->bYc:Landroid/support/v4/view/ViewPager;

    .line 93
    sget p1, Ldef/bbg$h;->tv_duration:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGh:Landroid/widget/TextView;

    .line 94
    sget p1, Ldef/bbg$h;->cb_album_check:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    .line 96
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "KEY_INPUT_REQUEST_CODE"

    const/4 v1, 0x0

    .line 97
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mRequestCode:I

    const-string v0, "KEY_INPUT_WIDGET"

    .line 98
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const-string v0, "KEY_INPUT_CHECKED_LIST"

    .line 99
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    const-string v0, "KEY_INPUT_CURRENT_POSITION"

    .line 100
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    const-string v0, "KEY_INPUT_GALLERY_CHECKABLE"

    const/4 v1, 0x1

    .line 101
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEm:Z

    const-string v0, "KEY_INPUT_NAVIGATION_ALPHA"

    const/16 v2, 0x50

    .line 102
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEn:I

    .line 104
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    if-nez p1, :cond_0

    const-string p1, "AlbumGallery"

    const-string v0, "Parameter error."

    .line 105
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "The checkedList can be null."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqY()V

    goto :goto_2

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_3

    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne p1, v0, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGz:Ljava/util/Map;

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 116
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cGz:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 118
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqM()V

    .line 119
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqV()V

    .line 121
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mP(I)V

    goto :goto_2

    :cond_3
    :goto_1
    const-string p1, "AlbumGallery"

    const-string v0, "Parameter error."

    .line 109
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The currentPosition is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->dx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", the checkedList.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cDV:Ljava/util/ArrayList;

    .line 111
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 109
    invoke-static {p1, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 112
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqY()V

    :goto_2
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Ldef/bbg$l;->album_menu_preview:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 209
    sget v0, Ldef/bbg$h;->album_menu_finish:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFG:Landroid/view/MenuItem;

    .line 210
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cEm:Z

    if-nez p1, :cond_0

    .line 211
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFG:Landroid/view/MenuItem;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 213
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqW()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mS(I)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 324
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFs:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 325
    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->cFt:Lcom/mimikko/mimikkoui/photo_process/album/a;

    .line 326
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    .line 219
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 220
    sget v0, Ldef/bbg$h;->album_menu_finish:I

    if-ne p1, v0, :cond_0

    .line 221
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqX()V

    goto :goto_0

    :cond_0
    const v0, 0x102002c

    if-ne p1, v0, :cond_1

    .line 223
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqY()V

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

    .line 271
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    invoke-static {p3}, Ldef/bcx;->r([I)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->mQ(I)V

    goto :goto_0

    .line 275
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity;->aqO()V

    :goto_0
    return-void
.end method
