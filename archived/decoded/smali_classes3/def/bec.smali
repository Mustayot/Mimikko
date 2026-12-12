.class public Ldef/bec;
.super Ljava/lang/Object;
.source "ClippingManger.java"


# static fields
.field private static final bJD:Ljava/lang/String; = "mimikko/temp"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;IIII)V
    .locals 3

    .line 23
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->Y(Landroid/app/Activity;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 25
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->i([Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    .line 27
    invoke-static {}, Ldef/bec;->asm()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v2

    const-string v1, "mimikko/temp"

    aput-object v1, p1, v0

    invoke-static {p1}, Ldef/bec;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->hE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 29
    invoke-virtual {p0, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->bI(II)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    int-to-float p1, p4

    int-to-float p2, p5

    .line 31
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->E(FF)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 33
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->mZ(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/16 p1, 0x64

    .line 35
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->na(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/4 p1, 0x3

    .line 37
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->mY(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 39
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->ark()Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 41
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->es(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 43
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->et(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 45
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->eu(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 47
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->ev(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 49
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->ew(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 51
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->arp()Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    move-result-object p1

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->a(Lcom/mimikko/mimikkoui/photo_process/durban/Controller;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/16 p1, 0xc8

    .line 52
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->nb(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 53
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->start()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;IIII)V
    .locals 3

    .line 57
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->Y(Landroid/app/Activity;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 59
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->i([Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 61
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->hE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 63
    invoke-virtual {p0, p3, p4}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->bI(II)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    int-to-float p1, p5

    int-to-float p2, p6

    .line 65
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->E(FF)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 67
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->mZ(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/16 p1, 0x64

    .line 69
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->na(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/4 p1, 0x3

    .line 71
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->mY(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 73
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;->ark()Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 75
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->es(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 77
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->et(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 79
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->eu(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 81
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->ev(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 83
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->ew(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;

    move-result-object p1

    .line 85
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->arp()Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    move-result-object p1

    .line 72
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->a(Lcom/mimikko/mimikkoui/photo_process/durban/Controller;)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    const/16 p1, 0xc8

    .line 86
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->nb(I)Lcom/mimikko/mimikkoui/photo_process/durban/a;

    move-result-object p0

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->start()V

    return-void
.end method

.method private static asm()Ljava/lang/String;
    .locals 2

    .line 110
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 114
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getDownloadCacheDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static varargs e([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_2

    .line 99
    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_1

    .line 102
    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 103
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 104
    new-instance v2, Ljava/io/File;

    aget-object v3, p0, v1

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    move-object v0, v2

    goto :goto_0

    .line 106
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static p(Landroid/content/Intent;)Ljava/lang/String;
    .locals 1
    .param p0    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 91
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/a;->n(Landroid/content/Intent;)Ljava/util/ArrayList;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method
