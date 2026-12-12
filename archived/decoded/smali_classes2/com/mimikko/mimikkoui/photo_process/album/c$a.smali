.class public final Lcom/mimikko/mimikkoui/photo_process/album/c$a;
.super Ljava/lang/Object;
.source "AlbumConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

.field private mLocale:Ljava/util/Locale;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/c$1;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Lcom/mimikko/mimikkoui/photo_process/album/d;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/c$a;)Ljava/util/Locale;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->mLocale:Ljava/util/Locale;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/photo_process/album/d;)Lcom/mimikko/mimikkoui/photo_process/album/c$a;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->cDH:Lcom/mimikko/mimikkoui/photo_process/album/d;

    return-object p0
.end method

.method public a(Ljava/util/Locale;)Lcom/mimikko/mimikkoui/photo_process/album/c$a;
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->mLocale:Ljava/util/Locale;

    return-object p0
.end method

.method public apV()Lcom/mimikko/mimikkoui/photo_process/album/c;
    .locals 2

    .line 101
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/c;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/c$a;Lcom/mimikko/mimikkoui/photo_process/album/c$1;)V

    return-object v0
.end method
