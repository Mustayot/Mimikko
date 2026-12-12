.class public Ldef/axn;
.super Ljava/lang/Object;
.source "MimikkoBackupManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/axn$a;
    }
.end annotation


# static fields
.field public static final MIME_TYPE:Ljava/lang/String; = "application/vnd.mimikko.backup"

.field private static final TAG:Ljava/lang/String; = "MimikkoBackupManagerJav"

.field public static final ceJ:Ljava/lang/String; = "shed"

.field public static final ceK:[Ljava/lang/String;

.field static final ceL:Ljava/lang/String; = "mimikko_note.db"

.field static final ceM:Ljava/lang/String; = "mimikko_sp_note.xml"


# instance fields
.field public ceN:Ldef/axl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/*"

    .line 29
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/axn;->ceK:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ldef/axl;

    invoke-direct {v0, p1, p2}, Ldef/axl;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    iput-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    .line 38
    invoke-direct {p0}, Ldef/axn;->agr()V

    .line 39
    invoke-direct {p0}, Ldef/axn;->ags()V

    .line 40
    invoke-direct {p0}, Ldef/axn;->agt()V

    .line 41
    invoke-direct {p0}, Ldef/axn;->agu()V

    return-void
.end method

.method public static F(Landroid/content/Context;Ljava/lang/String;)Ldef/axn;
    .locals 1

    .line 150
    new-instance v0, Ldef/axn;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ldef/axn;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    return-object v0
.end method

.method private agr()V
    .locals 2

    .line 48
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "schedule"

    invoke-virtual {v0, v1}, Ldef/axl;->fO(Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "launcher.db"

    invoke-virtual {v0, v1}, Ldef/axl;->fO(Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "weather_plugin"

    invoke-virtual {v0, v1}, Ldef/axl;->fO(Ljava/lang/String;)V

    return-void
.end method

.method private ags()V
    .locals 2

    .line 58
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_sp.xml"

    invoke-virtual {v0, v1}, Ldef/axl;->fP(Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_user_sp.xml"

    invoke-virtual {v0, v1}, Ldef/axl;->fP(Ljava/lang/String;)V

    .line 60
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_launcher_setting_sp.xml"

    invoke-virtual {v0, v1}, Ldef/axl;->fP(Ljava/lang/String;)V

    return-void
.end method

.method private agt()V
    .locals 2

    .line 67
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_wallpaper.xml"

    invoke-virtual {v0, v1}, Ldef/axl;->fQ(Ljava/lang/String;)V

    return-void
.end method

.method private agu()V
    .locals 2

    .line 74
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_note.db"

    invoke-virtual {v0, v1}, Ldef/axl;->fR(Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    const-string v1, "mimikko_sp_note.xml"

    invoke-virtual {v0, v1}, Ldef/axl;->fR(Ljava/lang/String;)V

    return-void
.end method

.method public static agy()Ljava/io/File;
    .locals 3

    .line 125
    new-instance v0, Ljava/io/File;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mimikko/backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 127
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method public static dN(Landroid/content/Context;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ldef/axn;",
            ">;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    invoke-static {}, Ldef/axn;->agy()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 135
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldef/bgw;->hv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "shed"

    .line 136
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "applicationId"

    .line 137
    invoke-static {p0, v5}, Ldef/bgp;->V(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 138
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".provider"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v4}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    .line 139
    invoke-static {p0, v4}, Ldef/axn;->i(Landroid/content/Context;Landroid/net/Uri;)Ldef/axn;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private h(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 3

    const/4 v0, 0x0

    .line 108
    :try_start_0
    invoke-static {p2}, Ldef/bgv;->A(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 109
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1

    .line 112
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-static {p1, p2}, Ldef/bgv;->k(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 114
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :cond_1
    return v0

    :catch_0
    move-exception p1

    const-string p2, "MimikkoBackupManagerJav"

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteUri "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static i(Landroid/content/Context;Landroid/net/Uri;)Ldef/axn;
    .locals 1

    .line 146
    new-instance v0, Ldef/axn;

    invoke-direct {v0, p0, p1}, Ldef/axn;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    return-object v0
.end method


# virtual methods
.method public agv()Ldef/axl;
    .locals 1

    .line 79
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    return-object v0
.end method

.method public agw()Ldef/axm;
    .locals 1

    .line 91
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    iget-object v0, v0, Ldef/axl;->ceB:Ldef/axm;

    return-object v0
.end method

.method public agx()Landroid/net/Uri;
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    invoke-virtual {v0}, Ldef/axl;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public b(Ljava/lang/String;Landroid/net/Uri;I)Ljava/lang/Boolean;
    .locals 1

    .line 83
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    invoke-virtual {v0, p1, p2, p3}, Ldef/axl;->a(Ljava/lang/String;Landroid/net/Uri;I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public dM(Landroid/content/Context;)Z
    .locals 1

    .line 99
    invoke-virtual {p0}, Ldef/axn;->agx()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 103
    :cond_0
    invoke-direct {p0, p1, v0}, Ldef/axn;->h(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method

.method public kL(I)Ljava/lang/Boolean;
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/axn;->ceN:Ldef/axl;

    invoke-virtual {v0, p1}, Ldef/axl;->kK(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
