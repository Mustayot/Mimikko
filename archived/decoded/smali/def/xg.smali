.class Ldef/xg;
.super Ljava/lang/Object;
.source "Config.java"


# instance fields
.field public final aPO:Ljava/io/File;

.field public final aPP:Ldef/xz;

.field public final aPQ:Ldef/xx;

.field public final aPR:Ldef/yk;

.field public final aPS:Ldef/yh;


# direct methods
.method constructor <init>(Ljava/io/File;Ldef/xz;Ldef/xx;Ldef/yk;Ldef/yh;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Ldef/xg;->aPO:Ljava/io/File;

    .line 25
    iput-object p2, p0, Ldef/xg;->aPP:Ldef/xz;

    .line 26
    iput-object p3, p0, Ldef/xg;->aPQ:Ldef/xx;

    .line 27
    iput-object p4, p0, Ldef/xg;->aPR:Ldef/yk;

    .line 28
    iput-object p5, p0, Ldef/xg;->aPS:Ldef/yh;

    return-void
.end method


# virtual methods
.method bI(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 32
    iget-object v0, p0, Ldef/xg;->aPP:Ldef/xz;

    invoke-interface {v0, p1}, Ldef/xz;->bT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ldef/xg;->aPO:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
