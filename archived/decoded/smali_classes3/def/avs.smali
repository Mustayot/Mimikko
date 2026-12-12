.class public Ldef/avs;
.super Ljava/lang/Object;
.source "SetDefDskModelManager.java"


# static fields
.field private static bUD:Ldef/avs;


# instance fields
.field private bUE:Ldef/avf;

.field private bUF:Z

.field private bUG:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ldef/avs;

    invoke-direct {v0}, Ldef/avs;-><init>()V

    sput-object v0, Ldef/avs;->bUD:Ldef/avs;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ldef/avf;

    invoke-direct {v0}, Ldef/avf;-><init>()V

    iput-object v0, p0, Ldef/avs;->bUE:Ldef/avf;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Ldef/avs;->bUF:Z

    .line 20
    iput-boolean v0, p0, Ldef/avs;->bUG:Z

    return-void
.end method

.method public static abE()Ldef/avs;
    .locals 1

    .line 26
    sget-object v0, Ldef/avs;->bUD:Ldef/avs;

    return-object v0
.end method


# virtual methods
.method public E(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_1

    .line 42
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-static {}, Ldef/avs;->abE()Ldef/avs;

    move-result-object p1

    iget-object p1, p1, Ldef/avs;->bUE:Ldef/avf;

    .line 46
    invoke-virtual {p1, p2}, Ldef/avf;->fk(Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public abF()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Ldef/avs;->bUF:Z

    return v0
.end method

.method public abG()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Ldef/avs;->bUG:Z

    return v0
.end method

.method public cM(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Ldef/avs;->bUF:Z

    return-void
.end method

.method public cN(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Ldef/avs;->bUG:Z

    return-void
.end method

.method public final di(Landroid/content/Context;)V
    .locals 1

    .line 35
    iget-boolean v0, p0, Ldef/avs;->bUG:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Ldef/avs;->bUG:Z

    const-string v0, "sl_pop"

    .line 37
    invoke-virtual {p0, p1, v0}, Ldef/avs;->E(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public fq(Ljava/lang/String;)Ldef/avs;
    .locals 1

    .line 30
    iget-object v0, p0, Ldef/avs;->bUE:Ldef/avf;

    invoke-virtual {v0, p1}, Ldef/avf;->fm(Ljava/lang/String;)V

    return-object p0
.end method
