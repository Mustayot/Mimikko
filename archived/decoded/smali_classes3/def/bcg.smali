.class public Ldef/bcg;
.super Ljava/lang/Object;
.source "MediaScanner.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;


# instance fields
.field private cEG:Landroid/media/MediaScannerConnection;

.field private cEH:Ldef/bch;

.field private cEI:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cEJ:[Ljava/lang/String;

.field private cEK:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ldef/bcg;->cEI:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Ldef/bcg;->cEK:I

    .line 45
    new-instance v0, Landroid/media/MediaScannerConnection;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Landroid/media/MediaScannerConnection;-><init>(Landroid/content/Context;Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;)V

    iput-object v0, p0, Ldef/bcg;->cEG:Landroid/media/MediaScannerConnection;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ldef/bch;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 57
    invoke-direct {p0, p1}, Ldef/bcg;-><init>(Landroid/content/Context;)V

    .line 58
    iput-object p2, p0, Ldef/bcg;->cEH:Ldef/bch;

    return-void
.end method

.method private aqE()V
    .locals 2

    .line 104
    invoke-virtual {p0}, Ldef/bcg;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bcg;->cEI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 105
    iget-object v0, p0, Ldef/bcg;->cEI:Ljava/util/LinkedList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Ldef/bcg;->cEJ:[Ljava/lang/String;

    .line 106
    iget-object v0, p0, Ldef/bcg;->cEG:Landroid/media/MediaScannerConnection;

    invoke-virtual {v0}, Landroid/media/MediaScannerConnection;->connect()V

    :cond_0
    return-void
.end method


# virtual methods
.method public bf(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 85
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/bcg;->f([Ljava/lang/String;)V

    return-void
.end method

.method public f([Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 94
    array-length v0, p1

    if-lez v0, :cond_0

    .line 95
    iget-object v0, p0, Ldef/bcg;->cEI:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 96
    invoke-direct {p0}, Ldef/bcg;->aqE()V

    :cond_0
    return-void
.end method

.method public ht(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 76
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, v0}, Ldef/bcg;->f([Ljava/lang/String;)V

    return-void
.end method

.method public isRunning()Z
    .locals 1

    .line 67
    iget-object v0, p0, Ldef/bcg;->cEG:Landroid/media/MediaScannerConnection;

    invoke-virtual {v0}, Landroid/media/MediaScannerConnection;->isConnected()Z

    move-result v0

    return v0
.end method

.method public onMediaScannerConnected()V
    .locals 6

    .line 112
    iget-object v0, p0, Ldef/bcg;->cEJ:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 113
    invoke-static {v3}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 114
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 115
    iget-object v5, p0, Ldef/bcg;->cEG:Landroid/media/MediaScannerConnection;

    invoke-virtual {v5, v3, v4}, Landroid/media/MediaScannerConnection;->scanFile(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1

    .line 121
    iget-object v0, p0, Ldef/bcg;->cEH:Ldef/bch;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bcg;->cEH:Ldef/bch;

    invoke-interface {v0, p1, p2}, Ldef/bch;->a(Ljava/lang/String;Landroid/net/Uri;)V

    .line 122
    :cond_0
    iget p1, p0, Ldef/bcg;->cEK:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldef/bcg;->cEK:I

    .line 123
    iget p1, p0, Ldef/bcg;->cEK:I

    iget-object p2, p0, Ldef/bcg;->cEJ:[Ljava/lang/String;

    array-length p2, p2

    if-ne p1, p2, :cond_2

    .line 124
    iget-object p1, p0, Ldef/bcg;->cEG:Landroid/media/MediaScannerConnection;

    invoke-virtual {p1}, Landroid/media/MediaScannerConnection;->disconnect()V

    .line 125
    iget-object p1, p0, Ldef/bcg;->cEH:Ldef/bch;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/bcg;->cEH:Ldef/bch;

    iget-object p2, p0, Ldef/bcg;->cEJ:[Ljava/lang/String;

    invoke-interface {p1, p2}, Ldef/bch;->g([Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    .line 126
    iput p1, p0, Ldef/bcg;->cEK:I

    const/4 p1, 0x0

    .line 127
    iput-object p1, p0, Ldef/bcg;->cEJ:[Ljava/lang/String;

    .line 128
    invoke-direct {p0}, Ldef/bcg;->aqE()V

    :cond_2
    return-void
.end method
