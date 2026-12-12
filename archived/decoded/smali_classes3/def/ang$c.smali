.class Ldef/ang$c;
.super Ljava/lang/Object;
.source "FileDownloadTaskLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ang;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private final bww:Ldef/ann$b;

.field private bwx:Z


# direct methods
.method constructor <init>(Ldef/ann$b;)V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    iput-object p1, p0, Ldef/ang$c;->bww:Ldef/ann$b;

    const/4 p1, 0x0

    .line 146
    iput-boolean p1, p0, Ldef/ang$c;->bwx:Z

    return-void
.end method


# virtual methods
.method public Tb()V
    .locals 1

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Ldef/ang$c;->bwx:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 165
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/ang$c;->bww:Ldef/ann$b;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public f(Ldef/amx;)Z
    .locals 1

    .line 159
    iget-object v0, p0, Ldef/ang$c;->bww:Ldef/ann$b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ang$c;->bww:Ldef/ann$b;

    invoke-interface {v0, p1}, Ldef/ann$b;->c(Ldef/amx;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public run()V
    .locals 1

    .line 151
    iget-boolean v0, p0, Ldef/ang$c;->bwx:Z

    if-eqz v0, :cond_0

    return-void

    .line 155
    :cond_0
    iget-object v0, p0, Ldef/ang$c;->bww:Ldef/ann$b;

    invoke-interface {v0}, Ldef/ann$b;->start()V

    return-void
.end method
