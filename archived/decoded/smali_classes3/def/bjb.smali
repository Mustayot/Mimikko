.class public Ldef/bjb;
.super Ljava/lang/Object;
.source "SkinProcessHelper.java"

# interfaces
.implements Ldef/bje;


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static cXH:Ldef/bjb;


# instance fields
.field private cXI:Lcom/mimikko/common/bean/SkinInfo;

.field private cXJ:Landroid/graphics/Bitmap;

.field private cXK:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ldef/bjg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Ldef/bjb;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/bjb;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    .line 246
    iput-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 46
    invoke-virtual {p0}, Ldef/bjb;->avf()V

    return-void
.end method

.method private synthetic a(Ldef/bjh;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    iput-object p2, p0, Ldef/bjb;->cXJ:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 171
    iget-object v0, p0, Ldef/bjb;->cXJ:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 172
    invoke-interface {p1, p2}, Ldef/bjh;->H(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method private static synthetic a(Ldef/bjh;Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 176
    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ldef/bjh;->iA(Ljava/lang/String;)V

    .line 178
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 179
    sget-object p0, Ldef/bjb;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "in preloadSkinImageByCustom RxJava error."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic ah(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    invoke-virtual {p0, p1, p2}, Ldef/bjb;->ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 165
    invoke-virtual {p0, p1, p2}, Ldef/bjb;->c(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public static avj()Ldef/bjb;
    .locals 2

    .line 50
    sget-object v0, Ldef/bjb;->cXH:Ldef/bjb;

    if-nez v0, :cond_1

    .line 51
    const-class v0, Ldef/bjb;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Ldef/bjb;->cXH:Ldef/bjb;

    if-nez v1, :cond_0

    .line 53
    new-instance v1, Ldef/bjb;

    invoke-direct {v1}, Ldef/bjb;-><init>()V

    sput-object v1, Ldef/bjb;->cXH:Ldef/bjb;

    .line 55
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 57
    :cond_1
    :goto_0
    sget-object v0, Ldef/bjb;->cXH:Ldef/bjb;

    return-object v0
.end method

.method private b(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    .line 231
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 232
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 233
    new-instance v6, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v6, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 234
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v2, Ldef/bic$f;->skin_bg_shader_color:I

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 235
    invoke-virtual {v6, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 236
    invoke-virtual {v1, p3, p1, p1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 237
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float v4, p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float v5, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method public static gE(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    .line 242
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "skin"

    const/4 v1, 0x1

    aput-object p0, v0, v1

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$1aJpOjL-9krW3fOmIeaKONc76i4(Ldef/bjh;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/bjb;->a(Ldef/bjh;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$MtEgg7KJbzIy8m27xS8AHtXzb3A(Ldef/bjb;Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bjb;->ah(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$hNbac2swIqmGyOBIiBwmlGgJMVI(Ldef/bjb;Ldef/bjh;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bjb;->a(Ldef/bjh;Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public I(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ldef/bjb;->cXJ:Landroid/graphics/Bitmap;

    return-void
.end method

.method public a(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    add-int/lit8 p2, p2, 0x33

    .line 202
    invoke-direct {p0, p1, p2, p3}, Ldef/bjb;->b(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ldef/bjh;)V
    .locals 2

    .line 154
    invoke-virtual {p0}, Ldef/bjb;->avd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 157
    :cond_0
    invoke-virtual {p0}, Ldef/bjb;->avc()Ljava/lang/String;

    move-result-object v0

    .line 158
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 159
    sget-object p1, Ldef/bjb;->TAG:Ljava/lang/String;

    const-string p2, "in preloadSkinImageByCustom skinUrl is empty."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 162
    :cond_1
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;-><init>(Ldef/bjb;Landroid/content/Context;)V

    .line 163
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 167
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 168
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;-><init>(Ldef/bjb;Ldef/bjh;)V

    new-instance v1, Ldef/-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4;

    invoke-direct {v1, p2}, Ldef/-$$Lambda$bjb$1aJpOjL-9krW3fOmIeaKONc76i4;-><init>(Ldef/bjh;)V

    .line 169
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public a(Lcom/mimikko/common/bean/SkinInfo;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    return-void
.end method

.method public a(Ldef/bjg;)V
    .locals 1

    .line 248
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    .line 249
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 251
    :cond_0
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 252
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    invoke-interface {p1}, Ldef/bjg;->onSkinChanged()V

    :cond_1
    return-void
.end method

.method public ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 185
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->af(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public auZ()Landroid/graphics/Bitmap;
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/bjb;->cXJ:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public ava()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    .line 72
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "mimikko/skin"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "skin_picture.webp"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public avb()I
    .locals 1

    .line 98
    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinType()I

    move-result v0

    return v0
.end method

.method public avc()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public avd()Z
    .locals 2

    .line 108
    invoke-virtual {p0}, Ldef/bjb;->avb()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ave()Lcom/mimikko/common/bean/SkinInfo;
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    return-object v0
.end method

.method public avf()V
    .locals 2

    const-string v0, "getSkinInfo"

    .line 121
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 122
    invoke-static {}, Lcom/mimikko/common/b;->Xp()Lcom/mimikko/common/bean/SkinInfo;

    move-result-object v0

    iput-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    const-string v0, "getSkinInfo"

    .line 123
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 124
    sget-object v0, Ldef/bjb;->TAG:Ljava/lang/String;

    const-string v1, "updataSkinAttrs..."

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bjg;

    .line 127
    invoke-interface {v1}, Ldef/bjg;->onSkinChanged()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public avg()Z
    .locals 6

    .line 139
    invoke-virtual {p0}, Ldef/bjb;->getSkinThemeColor()I

    move-result v1

    .line 140
    invoke-virtual {p0}, Ldef/bjb;->getSkinFuzzy()I

    move-result v2

    invoke-virtual {p0}, Ldef/bjb;->getSkinAlpha()I

    move-result v3

    invoke-virtual {p0}, Ldef/bjb;->avc()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x3

    move-object v0, p0

    .line 139
    invoke-virtual/range {v0 .. v5}, Ldef/bjb;->b(IIIILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public avh()I
    .locals 2

    const-string v0, "141e00"

    const/16 v1, 0x10

    .line 219
    invoke-static {v0, v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    .line 220
    invoke-virtual {p0}, Ldef/bjb;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v1, v0

    return v1
.end method

.method public b(Ldef/bjg;)V
    .locals 1

    .line 258
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Ldef/bjb;->cXK:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(IIIILjava/lang/String;)Z
    .locals 0

    .line 145
    invoke-static {p1, p2, p3, p4, p5}, Lcom/mimikko/common/b;->a(IIIILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 146
    invoke-virtual {p0}, Ldef/bjb;->avf()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public c(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 3

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 193
    :cond_0
    invoke-virtual {p0}, Ldef/bjb;->getSkinAlpha()I

    move-result v0

    add-int/lit8 v0, v0, 0x33

    .line 194
    invoke-virtual {p0}, Ldef/bjb;->getSkinFuzzy()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 195
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2, v1}, Ldef/bja;->oh(I)F

    move-result v2

    invoke-static {p1, p2, v1, v2}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 196
    invoke-direct {p0, p1, v0, p2}, Ldef/bjb;->b(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public d(Landroid/content/Context;Landroid/graphics/Bitmap;)Z
    .locals 1

    .line 208
    invoke-virtual {p0, p1}, Ldef/bjb;->gA(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {p0, p1}, Ldef/bjb;->gA(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 210
    invoke-virtual {p0}, Ldef/bjb;->ava()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {p0}, Ldef/bjb;->ava()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 214
    :cond_0
    invoke-static {p1}, Ldef/bjb;->gE(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "skin_picture.webp"

    invoke-static {p2, p1, v0}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public gA(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Ldef/bjb;->gE(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "skin_picture.webp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gC(Landroid/content/Context;)Z
    .locals 1

    .line 225
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cmp;->bcn()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 226
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cmp;->bco()I

    move-result p1

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getSkinAlpha()I
    .locals 1

    .line 83
    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinAlpha()I

    move-result v0

    return v0
.end method

.method public getSkinFuzzy()I
    .locals 1

    .line 88
    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinFuzzy()I

    move-result v0

    return v0
.end method

.method public getSkinThemeColor()I
    .locals 1

    .line 93
    invoke-virtual {p0}, Ldef/bjb;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bjb;->cXI:Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinThemeColor()I

    move-result v0

    goto :goto_0

    :cond_0
    const-string v0, "#f7657c"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0
.end method
