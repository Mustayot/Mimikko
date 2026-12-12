.class public Ldef/bfj;
.super Ldef/beq;
.source "IconPackThemePlugin.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "IconPackXTheme"


# instance fields
.field private cRA:Landroid/graphics/Bitmap;

.field private cRB:Landroid/graphics/Bitmap;

.field cRC:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cRD:Landroid/content/ComponentName;

.field cRt:I

.field cRu:I

.field cRv:I

.field cRw:I

.field cRx:Landroid/support/v4/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/ArrayMap<",
            "Landroid/content/ComponentName;",
            "Landroid/util/SparseIntArray;",
            ">;"
        }
    .end annotation
.end field

.field cRy:Landroid/support/v4/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/ArrayMap<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private cRz:Landroid/graphics/Bitmap;

.field mIconScale:F

.field mPackageName:Ljava/lang/String;

.field mResources:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ldef/beq;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 35
    iput v0, p0, Ldef/bfj;->mIconScale:F

    const-string v0, "com.android.calendar/com.android.calendar.AllInOneActivity"

    .line 39
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Ldef/bfj;->cRD:Landroid/content/ComponentName;

    return-void
.end method

.method private static a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 9
    .param p0    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 179
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 180
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 181
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, 0x1

    .line 182
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 183
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 184
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v6, 0x0

    .line 185
    invoke-virtual {v5, p1, v6, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 186
    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/4 v8, 0x0

    invoke-direct {p1, v8, v8, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    int-to-float v6, v0

    mul-float v6, v6, p2

    float-to-int v6, v6

    int-to-float v7, v1

    mul-float v7, v7, p2

    float-to-int p2, v7

    sub-int/2addr v0, v6

    .line 189
    div-int/2addr v0, v3

    sub-int/2addr v1, p2

    .line 190
    div-int/2addr v1, v3

    .line 191
    new-instance v3, Landroid/graphics/Rect;

    add-int/2addr v6, v0

    add-int/2addr p2, v1

    invoke-direct {v3, v0, v1, v6, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 192
    invoke-virtual {v5, p0, p1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 p0, 0x0

    .line 193
    invoke-virtual {v5, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object v4
.end method

.method private atv()Landroid/graphics/Bitmap;
    .locals 2

    .line 140
    iget-object v0, p0, Ldef/bfj;->cRB:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ldef/bfd;->E(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Ldef/bfj;->cRw:I

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {p0}, Ldef/bfj;->atm()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Ldef/bfj;->cRw:I

    invoke-static {v0, v1}, Ldef/bfd;->b(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ldef/bfj;->cRB:Landroid/graphics/Bitmap;

    .line 143
    :cond_0
    iget-object v0, p0, Ldef/bfj;->cRB:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private atw()Landroid/graphics/Bitmap;
    .locals 2

    .line 147
    iget-object v0, p0, Ldef/bfj;->cRz:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ldef/bfd;->E(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Ldef/bfj;->cRu:I

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {p0}, Ldef/bfj;->atm()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Ldef/bfj;->cRu:I

    invoke-static {v0, v1}, Ldef/bfd;->b(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ldef/bfj;->cRz:Landroid/graphics/Bitmap;

    .line 150
    :cond_0
    iget-object v0, p0, Ldef/bfj;->cRz:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private atx()Landroid/graphics/Bitmap;
    .locals 2

    .line 154
    iget-object v0, p0, Ldef/bfj;->cRA:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ldef/bfd;->E(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Ldef/bfj;->cRv:I

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {p0}, Ldef/bfj;->atm()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Ldef/bfj;->cRv:I

    invoke-static {v0, v1}, Ldef/bfd;->b(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ldef/bfj;->cRA:Landroid/graphics/Bitmap;

    .line 157
    :cond_0
    iget-object v0, p0, Ldef/bfj;->cRA:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private static b(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 8
    .param p0    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 162
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 164
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v3, 0x1

    .line 165
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 166
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 167
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 168
    new-instance v5, Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 169
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v0, v6, v6, v1, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 170
    invoke-virtual {v4, p0, v0, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 171
    new-instance p0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 172
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v6, v6, p0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 173
    invoke-virtual {v4, p1, v0, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 p0, 0x0

    .line 174
    invoke-virtual {v4, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object v3
.end method


# virtual methods
.method public a(Landroid/content/ComponentName;I)Landroid/graphics/Bitmap;
    .locals 1
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 70
    iget-object v0, p0, Ldef/bfj;->cRx:Landroid/support/v4/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/support/v4/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 p2, p2, -0x1

    .line 75
    invoke-virtual {p1, p2}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 79
    :cond_1
    iget-object p2, p0, Ldef/bfj;->mResources:Landroid/content/res/Resources;

    invoke-static {p2, p1}, Ldef/bfd;->b(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/graphics/Bitmap;Landroid/content/ComponentName;)Landroid/graphics/Bitmap;
    .locals 3
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 103
    invoke-direct {p0}, Ldef/bfj;->atw()Landroid/graphics/Bitmap;

    move-result-object p2

    .line 104
    invoke-direct {p0}, Ldef/bfj;->atv()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 105
    invoke-direct {p0}, Ldef/bfj;->atx()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 106
    iget v2, p0, Ldef/bfj;->mIconScale:F

    if-eqz p2, :cond_0

    .line 110
    invoke-static {p1, p2, v2}, Ldef/bfj;->a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 111
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    move-object p1, p2

    :cond_0
    if-eqz v0, :cond_1

    .line 116
    invoke-static {p1, v0}, Ldef/bfj;->b(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 117
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    move-object p1, p2

    :cond_1
    if-eqz v1, :cond_2

    const/high16 p2, 0x3f800000    # 1.0f

    .line 121
    invoke-static {v1, p1, p2}, Ldef/bfj;->a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 122
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    move-object p1, p2

    :cond_2
    return-object p1
.end method

.method public a(Landroid/content/Context;Ldef/bfa;)Z
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 44
    invoke-super {p0, p1, p2}, Ldef/beq;->a(Landroid/content/Context;Ldef/bfa;)Z

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 46
    iget-object v0, p2, Ldef/bfa;->packageName:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Ldef/bfi;->a(Landroid/content/Context;Ljava/lang/String;Ldef/bfj;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "IconPackXTheme"

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate parseIconPack error pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Ldef/bfa;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bfn;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 50
    :cond_0
    iget p1, p0, Ldef/bfj;->cRt:I

    iput p1, p2, Ldef/bfa;->versionCode:I

    const-string p1, "IconPackXTheme"

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate... info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bfn;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public atl()Z
    .locals 1

    .line 89
    iget-object v0, p0, Ldef/bfj;->cRx:Landroid/support/v4/util/ArrayMap;

    invoke-virtual {v0}, Landroid/support/v4/util/ArrayMap;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public atm()Landroid/content/res/Resources;
    .locals 1

    .line 65
    iget-object v0, p0, Ldef/bfj;->mResources:Landroid/content/res/Resources;

    return-object v0
.end method

.method public atn()Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public ato()Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public f(Landroid/content/ComponentName;)Landroid/graphics/Bitmap;
    .locals 1
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 94
    iget-object v0, p0, Ldef/bfj;->cRy:Landroid/support/v4/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/support/v4/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_1

    .line 95
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object v0, p0, Ldef/bfj;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Ldef/bfd;->b(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public nH(I)Landroid/graphics/Bitmap;
    .locals 1

    .line 84
    iget-object v0, p0, Ldef/bfj;->cRD:Landroid/content/ComponentName;

    invoke-virtual {p0, v0, p1}, Ldef/bfj;->a(Landroid/content/ComponentName;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 3

    const/4 v0, 0x3

    .line 57
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldef/bfj;->cRz:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Ldef/bfj;->cRB:Landroid/graphics/Bitmap;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Ldef/bfj;->cRA:Landroid/graphics/Bitmap;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Ldef/bfj;->a([Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Ldef/bfj;->cRz:Landroid/graphics/Bitmap;

    .line 59
    iput-object v0, p0, Ldef/bfj;->cRB:Landroid/graphics/Bitmap;

    .line 60
    iput-object v0, p0, Ldef/bfj;->cRA:Landroid/graphics/Bitmap;

    return-void
.end method
