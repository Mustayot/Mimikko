.class public Lcom/mimikko/mimikkoui/photo_process/album/c;
.super Ljava/lang/Object;
.source "AlbumConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/c$a;
    }
.end annotation


# instance fields
.field private cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

.field private mLocale:Ljava/util/Locale;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object v0

    if-nez v0, :cond_0

    .line 42
    invoke-static {}, Ldef/bci;->aqF()Ldef/bci;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->a(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/c;->cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

    .line 43
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->b(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Ljava/util/Locale;

    move-result-object v0

    if-nez v0, :cond_1

    .line 44
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->b(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Ljava/util/Locale;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/c;->mLocale:Ljava/util/Locale;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/c$a;Lcom/mimikko/mimikkoui/photo_process/album/c$1;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/c;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)V

    return-void
.end method

.method public static fg(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/c$a;
    .locals 2

    .line 34
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/c$1;)V

    return-object v0
.end method


# virtual methods
.method public apU()Lcom/mimikko/mimikkoui/photo_process/album/d;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/c;->cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

    return-object v0
.end method

.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/c;->mLocale:Ljava/util/Locale;

    return-object v0
.end method
