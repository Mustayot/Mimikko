.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/image/MimikkoGlideModule;
.super Ldef/px;
.source "MimikkoGlideModule.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ldef/px;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Landroid/content/Context;Lcom/bumptech/glide/e;)V
    .locals 5

    .line 27
    new-instance v0, Ldef/ni$a;

    invoke-direct {v0, p1}, Ldef/ni$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ldef/ni$a;->yx()Ldef/ni;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Ldef/ni;->yv()I

    move-result v1

    .line 30
    invoke-virtual {v0}, Ldef/ni;->yu()I

    move-result v0

    const/high16 v2, 0xf00000

    if-le v1, v2, :cond_0

    .line 32
    new-instance v1, Ldef/mr;

    int-to-long v3, v2

    invoke-direct {v1, v3, v4}, Ldef/mr;-><init>(J)V

    invoke-virtual {p2, v1}, Lcom/bumptech/glide/e;->a(Ldef/ml;)Lcom/bumptech/glide/e;

    :cond_0
    if-le v0, v2, :cond_1

    .line 35
    new-instance v0, Ldef/nf;

    int-to-long v1, v2

    invoke-direct {v0, v1, v2}, Ldef/nf;-><init>(J)V

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/e;->a(Ldef/ng;)Lcom/bumptech/glide/e;

    .line 39
    :cond_1
    new-instance v0, Ldef/nd;

    const-string v1, "mimikko/temp"

    const-wide/32 v2, 0x6400000

    invoke-direct {v0, p1, v1, v2, v3}, Ldef/nd;-><init>(Landroid/content/Context;Ljava/lang/String;J)V

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/e;->a(Ldef/mx$a;)Lcom/bumptech/glide/e;

    const-string v0, "mounted"

    .line 40
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 41
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "mimikko/temp"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 43
    new-instance v0, Ldef/na;

    invoke-direct {v0, p1, v2, v3}, Ldef/na;-><init>(Ljava/lang/String;J)V

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/e;->a(Ldef/mx$a;)Lcom/bumptech/glide/e;

    goto :goto_0

    .line 45
    :cond_2
    new-instance v0, Ldef/nd;

    const-string v1, "mimikko/temp"

    invoke-direct {v0, p1, v1, v2, v3}, Ldef/nd;-><init>(Landroid/content/Context;Ljava/lang/String;J)V

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/e;->a(Ldef/mx$a;)Lcom/bumptech/glide/e;

    :goto_0
    return-void
.end method

.method public zZ()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
