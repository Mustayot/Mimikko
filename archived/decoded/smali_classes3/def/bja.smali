.class public Ldef/bja;
.super Ljava/lang/Object;
.source "SkinManager.java"

# interfaces
.implements Ldef/bjd;
.implements Ldef/bje;


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinManager"

.field private static volatile cXB:Ldef/bja; = null

.field public static final cXC:I = 0x33

.field public static final cXD:I = 0x5

.field public static final cXE:I = 0x3

.field public static final cXF:Ljava/lang/String; = "skin_picture.webp"


# instance fields
.field private cXG:Ldef/biz;

.field private cXx:Ldef/bjb;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-static {}, Ldef/bjb;->avj()Ldef/bjb;

    move-result-object v0

    iput-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    .line 59
    invoke-static {}, Ldef/biz;->auV()Ldef/biz;

    move-result-object v0

    iput-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    return-void
.end method

.method public static auY()Ldef/bja;
    .locals 2

    .line 47
    sget-object v0, Ldef/bja;->cXB:Ldef/bja;

    if-nez v0, :cond_1

    .line 48
    const-class v0, Ldef/bja;

    monitor-enter v0

    .line 49
    :try_start_0
    sget-object v1, Ldef/bja;->cXB:Ldef/bja;

    if-nez v1, :cond_0

    .line 50
    new-instance v1, Ldef/bja;

    invoke-direct {v1}, Ldef/bja;-><init>()V

    sput-object v1, Ldef/bja;->cXB:Ldef/bja;

    .line 52
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 54
    :cond_1
    :goto_0
    sget-object v0, Ldef/bja;->cXB:Ldef/bja;

    return-object v0
.end method


# virtual methods
.method public I(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->I(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public a(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 183
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bjb;->a(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;IIILjava/lang/String;)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 222
    invoke-virtual/range {v0 .. v6}, Ldef/bja;->a(Landroid/content/Context;IIILjava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public a(Landroid/content/Context;IIILjava/lang/String;Landroid/graphics/Bitmap;Ldef/bji;)V
    .locals 8

    .line 233
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Ldef/biz;->a(Landroid/content/Context;IIILjava/lang/String;Landroid/graphics/Bitmap;Ldef/bji;)V

    return-void
.end method

.method public a(Landroid/content/Context;IIILjava/lang/String;Ldef/bji;)V
    .locals 7

    .line 227
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Ldef/biz;->a(Landroid/content/Context;IIILjava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public a(Landroid/content/Context;Ldef/bjh;)V
    .locals 1

    .line 168
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1, p2}, Ldef/bjb;->a(Landroid/content/Context;Ldef/bjh;)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    .line 208
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/biz;->a(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public a(Lcom/mimikko/common/bean/SkinInfo;)V
    .locals 1

    .line 149
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->a(Lcom/mimikko/common/bean/SkinInfo;)V

    return-void
.end method

.method public a(Ldef/bjg;)V
    .locals 1

    .line 80
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->a(Ldef/bjg;)V

    return-void
.end method

.method public ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 173
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1, p2}, Ldef/bjb;->ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public auZ()Landroid/graphics/Bitmap;
    .locals 1

    .line 89
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->auZ()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public ava()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->ava()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public avb()I
    .locals 1

    .line 124
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avb()I

    move-result v0

    return v0
.end method

.method public avc()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public avd()Z
    .locals 1

    .line 134
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avd()Z

    move-result v0

    return v0
.end method

.method public ave()Lcom/mimikko/common/bean/SkinInfo;
    .locals 1

    .line 139
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->ave()Lcom/mimikko/common/bean/SkinInfo;

    move-result-object v0

    return-object v0
.end method

.method public avf()V
    .locals 1

    .line 144
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avf()V

    return-void
.end method

.method public avg()Z
    .locals 1

    .line 154
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avg()Z

    move-result v0

    return v0
.end method

.method public avh()I
    .locals 1

    .line 193
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avh()I

    move-result v0

    return v0
.end method

.method public avi()Lskin/support/app/e;
    .locals 4

    .line 245
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->bbe()Ljava/util/List;

    move-result-object v0

    .line 246
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lskin/support/app/e;

    .line 247
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Ldef/biy;

    .line 248
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public b(Landroid/app/Application;)V
    .locals 3

    const-string v0, "SkinManager"

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init color=#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-static {p1}, Ldef/clo;->g(Landroid/app/Application;)Ldef/clo;

    move-result-object v0

    new-instance v1, Ldef/cmc;

    invoke-direct {v1}, Ldef/cmc;-><init>()V

    .line 65
    invoke-virtual {v0, v1}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    move-result-object v0

    new-instance v1, Ldef/cls;

    invoke-direct {v1}, Ldef/cls;-><init>()V

    .line 66
    invoke-virtual {v0, v1}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    move-result-object v0

    new-instance v1, Lskin/support/app/b;

    invoke-direct {v1}, Lskin/support/app/b;-><init>()V

    .line 67
    invoke-virtual {v0, v1}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    move-result-object v0

    new-instance v1, Ldef/biy;

    invoke-direct {v1}, Ldef/biy;-><init>()V

    .line 68
    invoke-virtual {v0, v1}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    move-result-object v0

    const/4 v1, 0x0

    .line 69
    invoke-virtual {v0, v1}, Ldef/clo;->gS(Z)Ldef/clo;

    move-result-object v0

    .line 70
    invoke-virtual {v0, v1}, Ldef/clo;->gT(Z)Ldef/clo;

    move-result-object v0

    .line 71
    invoke-virtual {v0, v1}, Ldef/clo;->gR(Z)Ldef/clo;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Ldef/clo;->bbk()Landroid/os/AsyncTask;

    .line 73
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    new-instance v1, Ldef/bix;

    invoke-direct {v1}, Ldef/bix;-><init>()V

    invoke-virtual {v0, v1}, Ldef/clo;->a(Ldef/clo$c;)Ldef/clo;

    .line 75
    invoke-virtual {p0, p1}, Ldef/bja;->gB(Landroid/content/Context;)V

    const-string p1, "SkinManager"

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init color=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    .line 213
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/biz;->b(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public b(Ldef/bjg;)V
    .locals 1

    .line 84
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->b(Ldef/bjg;)V

    return-void
.end method

.method public b(IIIILjava/lang/String;)Z
    .locals 6

    .line 159
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bjb;->b(IIIILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 178
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1, p2}, Ldef/bjb;->c(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    .line 218
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    invoke-virtual {v0, p1, p2, p3}, Ldef/biz;->c(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public d(Landroid/content/Context;Landroid/graphics/Bitmap;)Z
    .locals 1

    .line 188
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1, p2}, Ldef/bjb;->d(Landroid/content/Context;Landroid/graphics/Bitmap;)Z

    move-result p1

    return p1
.end method

.method public gA(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->gA(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gB(Landroid/content/Context;)V
    .locals 2

    .line 163
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ldef/bjb;->a(Landroid/content/Context;Ldef/bjh;)V

    return-void
.end method

.method public gC(Landroid/content/Context;)Z
    .locals 1

    .line 198
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0, p1}, Ldef/bjb;->gC(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public gD(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 237
    invoke-virtual {p0, p1}, Ldef/bja;->gA(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {p0, p1}, Ldef/bja;->gA(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 240
    :cond_0
    invoke-virtual {p0}, Ldef/bja;->ava()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSkinAlpha()I
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->getSkinAlpha()I

    move-result v0

    return v0
.end method

.method public getSkinFuzzy()I
    .locals 1

    .line 114
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->getSkinFuzzy()I

    move-result v0

    return v0
.end method

.method public getSkinThemeColor()I
    .locals 1

    .line 119
    iget-object v0, p0, Ldef/bja;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->getSkinThemeColor()I

    move-result v0

    return v0
.end method

.method public gz(Landroid/content/Context;)V
    .locals 1

    .line 203
    iget-object v0, p0, Ldef/bja;->cXG:Ldef/biz;

    invoke-virtual {v0, p1}, Ldef/biz;->gz(Landroid/content/Context;)V

    return-void
.end method

.method public oh(I)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x6

    if-gt p1, v1, :cond_0

    return v0

    :cond_0
    const/16 v2, 0xc

    if-le p1, v1, :cond_1

    if-gt p1, v2, :cond_1

    const p1, 0x3f4ccccd    # 0.8f

    return p1

    :cond_1
    const/16 v1, 0x12

    if-le p1, v2, :cond_2

    if-gt p1, v1, :cond_2

    const p1, 0x3f19999a    # 0.6f

    return p1

    :cond_2
    const/16 v2, 0x15

    if-le p1, v1, :cond_3

    if-gt p1, v2, :cond_3

    const p1, 0x3ecccccd    # 0.4f

    return p1

    :cond_3
    if-le p1, v2, :cond_4

    const p1, 0x3e4ccccd    # 0.2f

    return p1

    :cond_4
    return v0
.end method
