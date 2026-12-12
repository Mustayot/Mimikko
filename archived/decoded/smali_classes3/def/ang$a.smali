.class Ldef/ang$a;
.super Ljava/lang/Object;
.source "FileDownloadTaskLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ang;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final bwt:Ldef/ang;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Ldef/ang;

    invoke-direct {v0}, Ldef/ang;-><init>()V

    sput-object v0, Ldef/ang$a;->bwt:Ldef/ang;

    .line 39
    invoke-static {}, Lcom/liulishuo/filedownloader/message/c;->UF()Lcom/liulishuo/filedownloader/message/c;

    move-result-object v0

    new-instance v1, Ldef/anq;

    invoke-direct {v1}, Ldef/anq;-><init>()V

    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/message/c;->a(Lcom/liulishuo/filedownloader/message/c$b;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic Ta()Ldef/ang;
    .locals 1

    .line 33
    sget-object v0, Ldef/ang$a;->bwt:Ldef/ang;

    return-object v0
.end method
