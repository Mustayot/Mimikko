.class public Ldef/bee;
.super Ljava/lang/Object;
.source "GalleryPickerUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ldef/bed;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bed<",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;>;)V"
        }
    .end annotation

    .line 17
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/b;->fb(Landroid/content/Context;)Ldef/bca;

    move-result-object v0

    .line 18
    invoke-interface {v0}, Ldef/bca;->aqk()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bbt;

    sget v1, Ldef/bbg$n;->album_title_selector:I

    .line 19
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/bbt;->hp(Ljava/lang/String;)Ldef/bbj;

    move-result-object p0

    check-cast p0, Ldef/bbt;

    const/4 v0, 0x1

    .line 23
    invoke-virtual {p0, v0}, Ldef/bbt;->ep(Z)Ldef/bbn;

    move-result-object p0

    check-cast p0, Ldef/bbt;

    new-instance v0, Ldef/-$$Lambda$bee$tWlfbbPG6XFO72pXmrt9ppLliZY;

    invoke-direct {v0, p1}, Ldef/-$$Lambda$bee$tWlfbbPG6XFO72pXmrt9ppLliZY;-><init>(Ldef/bed;)V

    .line 24
    invoke-virtual {p0, v0}, Ldef/bbt;->a(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbj;

    move-result-object p0

    check-cast p0, Ldef/bbt;

    new-instance v0, Ldef/-$$Lambda$bee$bGWKyTa2raWz_0hnOUYpFA1GsqM;

    invoke-direct {v0, p1}, Ldef/-$$Lambda$bee$bGWKyTa2raWz_0hnOUYpFA1GsqM;-><init>(Ldef/bed;)V

    .line 27
    invoke-virtual {p0, v0}, Ldef/bbt;->onCancel(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbj;

    move-result-object p0

    check-cast p0, Ldef/bbt;

    .line 30
    invoke-virtual {p0}, Ldef/bbt;->start()V

    return-void
.end method

.method private static synthetic a(Ldef/bed;ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-interface {p0, p1, p2}, Ldef/bed;->onCancel(ILjava/lang/String;)V

    return-void
.end method

.method private static synthetic a(Ldef/bed;ILjava/util/ArrayList;)V
    .locals 0

    .line 25
    invoke-interface {p0, p1, p2}, Ldef/bed;->i(ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$bGWKyTa2raWz_0hnOUYpFA1GsqM(Ldef/bed;ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bee;->a(Ldef/bed;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$tWlfbbPG6XFO72pXmrt9ppLliZY(Ldef/bed;ILjava/util/ArrayList;)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bee;->a(Ldef/bed;ILjava/util/ArrayList;)V

    return-void
.end method
