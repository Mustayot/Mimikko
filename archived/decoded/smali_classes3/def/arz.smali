.class public final Ldef/arz;
.super Ljava/lang/Object;
.source "AuthUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/arz$a;
    }
.end annotation


# static fields
.field private static A:I = 0x0

.field private static D:Ljava/lang/String; = null

.field private static E:Ljava/lang/String; = null

.field private static I:I = 0x0

.field private static L:I = 0x0

.field private static N:Z = false

.field private static O:Z = false

.field private static R:Z = false

.field private static T:I = 0x0

.field private static a:Ljava/lang/String; = "\u63d0\u793a\u4fe1\u606f"

.field private static b:Ljava/lang/String; = "\u786e\u8ba4"

.field private static bDJ:Z = false

.field private static bDL:J = 0x0L

.field private static bDR:Z = false

.field private static bDT:Z = false

.field private static bFc:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static bFg:J = 0x0L

.field private static bFh:Z = false

.field private static bFi:I = 0x0

.field private static bFj:Z = false

.field private static bFk:Z = false

.field private static bFl:Z = false

.field private static bFm:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/asa;",
            ">;"
        }
    .end annotation
.end field

.field private static bFn:J = 0x0L

.field private static bFo:I = 0x0

.field private static bFp:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static bFq:I = 0x0

.field private static bFr:I = 0x0

.field private static bFs:I = 0x0

.field private static c:Ljava/lang/String; = "\u53d6\u6d88"

.field private static d:Ljava/lang/String; = ""

.field private static e:Ljava/lang/String; = ""

.field private static f:Ljava/lang/String; = ""

.field private static g:Z = false

.field private static h:J = 0x0L

.field private static i:J = 0x0L

.field private static j:J = 0x1388L

.field private static k:Z = false

.field private static l:I = 0x0

.field private static m:Z = false

.field private static n:I = 0x0

.field private static o:Z = false

.field private static p:Z = true

.field private static q:I = 0x36ee80

.field private static r:I = 0x0

.field private static s:I = 0x0

.field private static t:Z = true

.field private static u:Z = true

.field private static v:Z = true

.field private static w:I = -0x1

.field private static x:J

.field private static y:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldef/arz;->y:Ljava/util/ArrayList;

    const/4 v0, 0x1

    sput-boolean v0, Ldef/arz;->z:Z

    const/4 v1, -0x1

    sput v1, Ldef/arz;->A:I

    const-wide/16 v2, 0x0

    sput-wide v2, Ldef/arz;->bFg:J

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Ldef/arz;->bFc:Ljava/util/ArrayList;

    const/4 v4, 0x0

    sput-boolean v4, Ldef/arz;->bFh:Z

    sput-boolean v4, Ldef/arz;->bDJ:Z

    const/16 v5, 0xbb8

    sput v5, Ldef/arz;->bFi:I

    sput v5, Ldef/arz;->I:I

    sput-boolean v0, Ldef/arz;->bFj:Z

    const-wide/32 v5, 0x493e0

    sput-wide v5, Ldef/arz;->bDL:J

    sput v1, Ldef/arz;->L:I

    sput-boolean v4, Ldef/arz;->bFk:Z

    sput-boolean v4, Ldef/arz;->N:Z

    sput-boolean v4, Ldef/arz;->O:Z

    sput-boolean v4, Ldef/arz;->bFl:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ldef/arz;->bFm:Ljava/util/List;

    sput-boolean v4, Ldef/arz;->R:Z

    sput-wide v2, Ldef/arz;->bFn:J

    sput v4, Ldef/arz;->T:I

    sput v4, Ldef/arz;->bFo:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ldef/arz;->bFp:Ljava/util/List;

    sput-boolean v0, Ldef/arz;->bDR:Z

    const/16 v0, 0x50

    sput v0, Ldef/arz;->bFq:I

    const v0, 0x1b7740

    sput v0, Ldef/arz;->bFr:I

    const v0, 0x36ee80

    sput v0, Ldef/arz;->bFs:I

    sput-boolean v4, Ldef/arz;->bDT:Z

    return-void
.end method

.method public static VY()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->bFj:Z

    return v0
.end method

.method public static declared-synchronized WA()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/asa;",
            ">;"
        }
    .end annotation

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ldef/arz;->bFm:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static WB()I
    .locals 1

    sget v0, Ldef/arz;->bFq:I

    return v0
.end method

.method public static declared-synchronized WC()I
    .locals 2

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget v1, Ldef/arz;->bFr:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized WD()I
    .locals 2

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget v1, Ldef/arz;->bFs:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static WE()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->bDT:Z

    return v0
.end method

.method public static Wq()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Ldef/arz;->y:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static Ww()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Ldef/arz;->bFc:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static Wx()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->t:Z

    return v0
.end method

.method public static Wy()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->bDJ:Z

    return v0
.end method

.method public static Wz()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->N:Z

    return v0
.end method

.method public static a(Z)V
    .locals 0

    const/4 p0, 0x0

    sput-boolean p0, Ldef/arz;->u:Z

    return-void
.end method

.method public static a()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->k:Z

    return v0
.end method

.method public static a(J)Z
    .locals 7

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    sget-boolean v2, Ldef/arz;->g:Z

    if-eqz v2, :cond_1

    sget-wide v2, Ldef/arz;->i:J

    sub-long v2, v0, v2

    sget-wide v4, Ldef/arz;->h:J

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    sub-long/2addr v0, p0

    sget-wide p0, Ldef/arz;->j:J

    cmp-long v2, v0, p0

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Ldef/arz;

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    sput-boolean v2, Ldef/arz;->u:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v2, "loc"

    invoke-static {v2}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v2

    invoke-static {p0}, Ldef/asj;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {p0, v2, v3, v4}, Ldef/ass;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/util/Map;)Ldef/ass$b;

    move-result-object v2

    if-eqz v2, :cond_0

    iget v3, v2, Ldef/ass$b;->a:I

    sput v3, Ldef/arz;->L:I

    invoke-static {p0, v2}, Ldef/arz;->a(Landroid/content/Context;Ldef/ass$b;)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_2
    const-string v2, "AuthUtil"

    const-string v3, "getConfig"

    invoke-static {p0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    :goto_0
    monitor-exit v0

    return v1

    :goto_1
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static a(Landroid/content/Context;J)Z
    .locals 6

    sget-boolean v0, Ldef/arz;->bDJ:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v2

    sub-long p1, v2, p1

    sget v0, Ldef/arz;->bFi:I

    int-to-long v4, v0

    cmp-long v0, p1, v4

    if-gez v0, :cond_1

    return v1

    :cond_1
    sget p1, Ldef/arz;->I:I

    const/4 p2, -0x1

    const/4 v0, 0x1

    if-ne p1, p2, :cond_2

    return v0

    :cond_2
    const-string p1, "pref"

    const-string p2, "ngpsTime"

    const-wide/16 v4, 0x0

    invoke-static {p0, p1, p2, v4, v5}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p1

    invoke-static {v2, v3, p1, p2}, Ldef/asf;->t(JJ)Z

    move-result p1

    if-nez p1, :cond_3

    :try_start_0
    const-string p1, "pref"

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "ngpsTime"

    invoke-interface {p1, p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string p2, "ngpsCount"

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-static {p1}, Ldef/arz$a;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "AuthUtil"

    const-string v1, "resetPrefsNGPS"

    invoke-static {p1, p2, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const-string p1, "pref"

    const-string p2, "ngpsCount"

    invoke-static {p0, p1, p2, v0}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v0

    :cond_3
    const-string p1, "pref"

    const-string p2, "ngpsCount"

    invoke-static {p0, p1, p2, v1}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    sget p2, Ldef/arz;->I:I

    if-ge p1, p2, :cond_4

    add-int/2addr p1, v0

    const-string p2, "pref"

    const-string v1, "ngpsCount"

    invoke-static {p0, p2, v1, p1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v0

    :cond_4
    return v1
.end method

.method private static a(Landroid/content/Context;Ldef/ass$b$b;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    iget-boolean v1, p1, Ldef/ass$b$b;->a:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v0, p1, Ldef/ass$b$b;->b:Ljava/lang/String;

    iget-object v2, p1, Ldef/ass$b$b;->c:Ljava/lang/String;

    iget-object p1, p1, Ldef/ass$b$b;->d:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p2, p3}, Ldef/asj;->P(Ljava/lang/String;Ljava/lang/String;)Ldef/ast;

    move-result-object p1

    new-instance p2, Ldef/aqb;

    invoke-direct {p2, v0, v2}, Ldef/aqb;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p2, p1}, Ldef/aqb;->a(Landroid/content/Context;Ldef/aqb;Ldef/ast;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    const/4 v1, 0x0

    :goto_0
    const-string p1, "AuthUtil"

    const-string p2, "downLoadPluginDex"

    invoke-static {p0, p1, p2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_1
    return v1
.end method

.method private static a(Landroid/content/Context;Ldef/ass$b;)Z
    .locals 13

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p1, Ldef/ass$b;->auj:Lorg/json/JSONObject;

    if-eqz v2, :cond_0

    const-string v3, "opflag"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Ldef/arz;->p:Z

    sput-boolean v2, Ldef/are;->a:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_1
    const-string v3, "AuthUtil"

    const-string v4, "loadConfigData_offlineLoc"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    sget-boolean v2, Ldef/arz;->p:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_16

    if-eqz v2, :cond_1

    :try_start_2
    iget-object v2, p1, Ldef/ass$b;->bGH:Ldef/ass$b$b;

    if-eqz v2, :cond_1

    const-string v3, "OfflineLocation"

    const-string v4, "1.0.0"

    invoke-static {p0, v2, v3, v4}, Ldef/arz;->a(Landroid/content/Context;Ldef/ass$b$b;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Ldef/arz;->N:Z

    const-string v2, "pref"

    const-string v3, "oAble"

    sget-boolean v4, Ldef/arz;->N:Z

    invoke-static {p0, v2, v3, v4}, Ldef/arz$a;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_3
    const-string v3, "AuthUtil"

    const-string v4, "loadConfigData_OfflineDex"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_16

    :cond_1
    :goto_1
    const/4 v2, -0x1

    const-wide/16 v3, 0x0

    :try_start_4
    iget-object v5, p1, Ldef/ass$b;->c:Lorg/json/JSONObject;

    if-eqz v5, :cond_3

    const-string v6, "callamapflag"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Ldef/arz;->v:Z

    if-eqz v6, :cond_3

    const-string v6, "count"

    sget v7, Ldef/arz;->w:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    sput v6, Ldef/arz;->w:I

    const-string v6, "sysTime"

    sget-wide v7, Ldef/arz;->x:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    sput-wide v6, Ldef/arz;->x:J

    const-string v6, "sn"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_2

    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2

    sget-object v7, Ldef/arz;->y:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    sget v5, Ldef/arz;->w:I

    if-eq v5, v2, :cond_3

    sget-wide v5, Ldef/arz;->x:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_3

    const-string v5, "pref"

    const-string v6, "nowtime"

    invoke-static {p0, v5, v6, v3, v4}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v5

    sget-wide v7, Ldef/arz;->x:J

    invoke-static {v7, v8, v5, v6}, Ldef/asf;->s(JJ)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {p0}, Ldef/arz;->bU(Landroid/content/Context;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v5

    :try_start_5
    const-string v6, "AuthUtil"

    const-string v7, "loadConfigData_callAMapSer"

    invoke-static {v5, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_16

    :cond_3
    :goto_3
    :try_start_6
    iget-object v5, p1, Ldef/ass$b;->f:Lorg/json/JSONObject;

    if-eqz v5, :cond_5

    const-string v6, "amappushflag"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Ldef/arz;->z:Z

    if-eqz v6, :cond_5

    const-string v6, "count"

    sget v7, Ldef/arz;->A:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    sput v6, Ldef/arz;->A:I

    const-string v6, "sysTime"

    sget-wide v7, Ldef/arz;->bFg:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    sput-wide v6, Ldef/arz;->bFg:J

    const-string v6, "sn"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_4

    const/4 v6, 0x0

    :goto_4
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_4

    sget-object v7, Ldef/arz;->bFc:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_4
    sget v5, Ldef/arz;->A:I

    if-eq v5, v2, :cond_5

    sget-wide v5, Ldef/arz;->bFg:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_5

    const-string v5, "pref"

    const-string v6, "pushSerTime"

    invoke-static {p0, v5, v6, v3, v4}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v3

    sget-wide v5, Ldef/arz;->bFg:J

    invoke-static {v5, v6, v3, v4}, Ldef/asf;->s(JJ)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {p0}, Ldef/arz;->i(Landroid/content/Context;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_5

    :catch_3
    move-exception v3

    :try_start_7
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_callAMapPush"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_16

    :cond_5
    :goto_5
    :try_start_8
    iget-object v3, p1, Ldef/ass$b;->bGC:Lorg/json/JSONObject;

    if-eqz v3, :cond_a

    const-string v4, "f"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Ldef/arz;->bFh:Z

    const-string v4, "mco"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    sput v4, Ldef/arz;->r:I

    const-string v4, "co"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    sput v4, Ldef/arz;->s:I

    const-string v4, "it"

    const/16 v5, 0xe10

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    sput v4, Ldef/arz;->q:I

    const v5, 0x36ee80

    if-ge v4, v5, :cond_6

    sput v5, Ldef/arz;->q:I

    :cond_6
    const-string v4, "a"

    const-string v5, "\u63d0\u793a\u4fe1\u606f"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ldef/arz;->a:Ljava/lang/String;

    const-string v4, "o"

    const-string v5, "\u786e\u8ba4"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ldef/arz;->b:Ljava/lang/String;

    const-string v4, "c"

    const-string v5, "\u53d6\u6d88"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ldef/arz;->c:Ljava/lang/String;

    const-string v4, "i"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ldef/arz;->d:Ljava/lang/String;

    const-string v4, "u"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ldef/arz;->e:Ljava/lang/String;

    const-string v4, "t"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Ldef/arz;->f:Ljava/lang/String;

    sget-object v3, Ldef/arz;->d:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "null"

    sget-object v4, Ldef/arz;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    :cond_7
    sget-object v3, Ldef/arz;->e:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "null"

    sget-object v4, Ldef/arz;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    :cond_8
    sget v3, Ldef/arz;->s:I

    sget v4, Ldef/arz;->r:I

    if-le v3, v4, :cond_a

    :cond_9
    sput-boolean v1, Ldef/arz;->bFh:Z
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_4

    goto :goto_6

    :catch_4
    move-exception v3

    :try_start_9
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_openAMap"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_16

    :cond_a
    :goto_6
    :try_start_a
    const-string v3, "loc"

    invoke-static {v3}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v3

    iget-object v4, p1, Ldef/ass$b;->bGE:Ldef/ass$b$d;

    const/4 v5, 0x0

    if-eqz v4, :cond_c

    iget-object v6, v4, Ldef/ass$b$d;->b:Ljava/lang/String;

    iget-object v7, v4, Ldef/ass$b$d;->a:Ljava/lang/String;

    iget-object v4, v4, Ldef/ass$b$d;->c:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_7

    :cond_b
    new-instance v4, Ldef/aqb;

    invoke-direct {v4, v7, v6}, Ldef/aqb;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v4, v3}, Ldef/aqb;->a(Landroid/content/Context;Ldef/aqb;Ldef/ast;)V

    goto :goto_8

    :cond_c
    :goto_7
    invoke-static {p0, v5, v3}, Ldef/aqb;->a(Landroid/content/Context;Ldef/aqb;Ldef/ast;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_8

    :catch_5
    move-exception v3

    :try_start_b
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_sdkUpdate"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_16

    :goto_8
    :try_start_c
    iget-object v3, p1, Ldef/ass$b;->bGF:Ldef/ass$b$c;

    if-eqz v3, :cond_d

    iget-object v4, v3, Ldef/ass$b$c;->a:Ljava/lang/String;

    sput-object v4, Ldef/arz;->D:Ljava/lang/String;

    iget-object v3, v3, Ldef/ass$b$c;->b:Ljava/lang/String;

    sput-object v3, Ldef/arz;->E:Ljava/lang/String;

    sget-object v3, Ldef/arz;->D:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_d

    sget-object v3, Ldef/arz;->E:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_d

    new-instance v3, Ldef/asx;

    const-string v4, "loc"

    sget-object v5, Ldef/arz;->D:Ljava/lang/String;

    sget-object v6, Ldef/arz;->E:Ljava/lang/String;

    invoke-direct {v3, p0, v4, v5, v6}, Ldef/asx;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ldef/asx;->a()V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_6

    goto :goto_9

    :catch_6
    move-exception v3

    :try_start_d
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_groupOffset"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_16

    :cond_d
    :goto_9
    :try_start_e
    iget-object v3, p1, Ldef/ass$b;->bGD:Ldef/ass$b$a;

    if-eqz v3, :cond_e

    iget-boolean v3, v3, Ldef/ass$b$a;->a:Z

    sput-boolean v3, Ldef/arz;->t:Z

    const-string v3, "pref"

    const-string v4, "exception"

    sget-boolean v5, Ldef/arz;->t:Z

    invoke-static {p0, v3, v4, v5}, Ldef/arz$a;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_7

    goto :goto_a

    :catch_7
    move-exception v3

    :try_start_f
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_uploadException"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_16

    :cond_e
    :goto_a
    const/4 v3, 0x2

    :try_start_10
    iget-object v4, p1, Ldef/ass$b;->h:Lorg/json/JSONObject;

    if-eqz v4, :cond_12

    const-string v5, "able"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_12

    const-string v5, "fs"

    invoke-static {v4, v5}, Ldef/arz;->e(Lorg/json/JSONObject;Ljava/lang/String;)Ldef/arz$a;

    move-result-object v5

    if-eqz v5, :cond_f

    iget-boolean v6, v5, Ldef/arz$a;->c:Z

    sput-boolean v6, Ldef/arz;->k:Z
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_b

    :try_start_11
    iget-object v5, v5, Ldef/arz$a;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sput v5, Ldef/arz;->l:I
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_11} :catch_8

    goto :goto_b

    :catch_8
    move-exception v5

    :try_start_12
    const-string v6, "AuthUtil"

    const-string v7, "loadconfig part2"

    invoke-static {v5, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_b
    const-string v5, "us"

    invoke-static {v4, v5}, Ldef/arz;->e(Lorg/json/JSONObject;Ljava/lang/String;)Ldef/arz$a;

    move-result-object v5

    if-eqz v5, :cond_10

    iget-boolean v6, v5, Ldef/arz$a;->c:Z

    sput-boolean v6, Ldef/arz;->m:Z

    iget-boolean v6, v5, Ldef/arz$a;->a:Z

    sput-boolean v6, Ldef/arz;->o:Z
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_12} :catch_b

    :try_start_13
    iget-object v5, v5, Ldef/arz$a;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sput v5, Ldef/arz;->n:I
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_13} :catch_9

    goto :goto_c

    :catch_9
    move-exception v5

    :try_start_14
    const-string v6, "AuthUtil"

    const-string v7, "loadconfig part1"

    invoke-static {v5, v6, v7}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_c
    sget v5, Ldef/arz;->n:I

    if-ge v5, v3, :cond_10

    sput-boolean v1, Ldef/arz;->m:Z

    :cond_10
    const-string v5, "rs"

    invoke-static {v4, v5}, Ldef/arz;->e(Lorg/json/JSONObject;Ljava/lang/String;)Ldef/arz$a;

    move-result-object v4

    if-eqz v4, :cond_12

    iget-boolean v5, v4, Ldef/arz$a;->c:Z

    sput-boolean v5, Ldef/arz;->g:Z

    if-eqz v5, :cond_11

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    sput-wide v5, Ldef/arz;->i:J

    iget v5, v4, Ldef/arz$a;->d:I

    mul-int/lit16 v5, v5, 0x3e8

    int-to-long v5, v5

    sput-wide v5, Ldef/arz;->j:J
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_14} :catch_b

    :cond_11
    :try_start_15
    iget-object v4, v4, Ldef/arz$a;->b:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    int-to-long v4, v4

    sput-wide v4, Ldef/arz;->h:J
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_15} :catch_a

    goto :goto_d

    :catch_a
    move-exception v4

    :try_start_16
    const-string v5, "AuthUtil"

    const-string v6, "loadconfig part"

    invoke-static {v4, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_16} :catch_b

    goto :goto_d

    :catch_b
    move-exception v4

    :try_start_17
    const-string v5, "AuthUtil"

    const-string v6, "loadConfigData_locate"

    invoke-static {v4, v5, v6}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_17} :catch_16

    :cond_12
    :goto_d
    :try_start_18
    iget-object v4, p1, Ldef/ass$b;->j:Lorg/json/JSONObject;

    if-eqz v4, :cond_14

    const-string v5, "able"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Ldef/arz;->bDJ:Z

    if-eqz v5, :cond_14

    const-string v5, "c"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-nez v5, :cond_13

    const/16 v5, 0xbb8

    sput v5, Ldef/arz;->bFi:I

    goto :goto_e

    :cond_13
    mul-int/lit16 v5, v5, 0x3e8

    sput v5, Ldef/arz;->bFi:I

    :goto_e
    const-string v5, "t"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    div-int/2addr v4, v3

    sput v4, Ldef/arz;->I:I
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_18} :catch_c

    goto :goto_f

    :catch_c
    move-exception v3

    :try_start_19
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_ngps"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_19} :catch_16

    :cond_14
    :goto_f
    :try_start_1a
    iget-object v3, p1, Ldef/ass$b;->k:Lorg/json/JSONObject;

    if-eqz v3, :cond_15

    const-string v4, "able"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Ldef/arz;->bFj:Z

    if-eqz v4, :cond_15

    const-string v4, "c"

    const/16 v5, 0x12c

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    int-to-long v3, v3

    sput-wide v3, Ldef/arz;->bDL:J
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_1a} :catch_d

    goto :goto_10

    :catch_d
    move-exception v3

    :try_start_1b
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_cacheAble"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1b} :catch_16

    :cond_15
    :goto_10
    :try_start_1c
    iget-object v3, p1, Ldef/ass$b;->bGG:Ldef/ass$b$b;

    if-eqz v3, :cond_16

    const-string v4, "Collection"

    const-string v5, "1.0.0"

    invoke-static {p0, v3, v4, v5}, Ldef/arz;->a(Landroid/content/Context;Ldef/ass$b$b;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Ldef/arz;->bFk:Z
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1c} :catch_e

    goto :goto_11

    :catch_e
    move-exception v3

    :try_start_1d
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_CollectorDex"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_1d} :catch_16

    :cond_16
    :goto_11
    :try_start_1e
    iget-object v3, p1, Ldef/ass$b;->bGI:Ldef/ass$b$b;

    if-eqz v3, :cond_17

    const-string v4, "HttpDNS"

    const-string v5, "1.0.0"

    invoke-static {p0, v3, v4, v5}, Ldef/arz;->a(Landroid/content/Context;Ldef/ass$b$b;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Ldef/arz;->O:Z

    if-nez v3, :cond_17

    const-string v3, "HttpDNS"

    const-string v4, "1.0.0"

    invoke-static {v3, v4}, Ldef/asj;->P(Ljava/lang/String;Ljava/lang/String;)Ldef/ast;

    move-result-object v3

    invoke-static {p0, v3}, Ldef/asc;->b(Landroid/content/Context;Ldef/ast;)Z

    move-result v3

    if-eqz v3, :cond_17

    const-string v3, "HttpDNS"

    const-string v4, "config|get dnsDex able is false"

    invoke-static {p0, v3, v4}, Ldef/asd;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_1e} :catch_f

    goto :goto_12

    :catch_f
    move-exception v3

    :try_start_1f
    const-string v4, "AuthUtil"

    const-string v5, "loadConfigData_dnsDex"

    invoke-static {v3, v4, v5}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_1f} :catch_16

    :cond_17
    :goto_12
    :try_start_20
    iget-object v3, p1, Ldef/ass$b;->l:Lorg/json/JSONObject;

    if-eqz v3, :cond_18

    const-string v4, "able"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Ldef/arz;->bFl:Z

    if-eqz v3, :cond_18

    const-string v3, "loc"

    invoke-static {p0, v3}, Ldef/aqb;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_20} :catch_10

    goto :goto_13

    :catch_10
    move-exception p0

    :try_start_21
    const-string v3, "AuthUtil"

    const-string v4, "loadConfigData_CallBackDex"

    invoke-static {p0, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_21} :catch_16

    :cond_18
    :goto_13
    :try_start_22
    iget-object p0, p1, Ldef/ass$b;->bGB:Lorg/json/JSONObject;

    if-eqz p0, :cond_1f

    const-string v3, "able"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Ldef/arz;->R:Z

    const-string v3, "sysTime"

    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v4

    invoke-virtual {p0, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    sput-wide v3, Ldef/arz;->bFn:J

    const-string v3, "n"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Ldef/arz;->T:I

    const-string v3, "nh"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Ldef/arz;->bFo:I

    sget-boolean v3, Ldef/arz;->R:Z

    if-eqz v3, :cond_1f

    sget v3, Ldef/arz;->T:I

    if-eq v3, v2, :cond_19

    sget v2, Ldef/arz;->T:I

    sget v3, Ldef/arz;->bFo:I

    if-lt v2, v3, :cond_1f

    :cond_19
    const-string v2, "l"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_14
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_22} :catch_13

    if-ge v3, v4, :cond_1d

    :try_start_23
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Ldef/asa;

    invoke-direct {v5}, Ldef/asa;-><init>()V

    const-string v6, "able"

    const-string v7, "false"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v5, Ldef/asa;->a:Z

    if-nez v6, :cond_1a

    goto :goto_16

    :cond_1a
    const-string v6, "pn"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Ldef/asa;->b:Ljava/lang/String;

    const-string v6, "cn"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Ldef/asa;->c:Ljava/lang/String;

    const-string v6, "a"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Ldef/asa;->e:Ljava/lang/String;

    const-string v6, "b"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_1c

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    :goto_15
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_1b

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_23} :catch_12

    :try_start_24
    const-string v11, "k"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "v"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v10, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_24} :catch_11

    :catch_11
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    :cond_1b
    :try_start_25
    iput-object v7, v5, Ldef/asa;->d:Ljava/util/List;

    :cond_1c
    const-string v6, "is"

    const-string v7, "false"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v5, Ldef/asa;->f:Z

    sget-object v4, Ldef/arz;->bFm:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_25} :catch_12

    :catch_12
    :goto_16
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_14

    :cond_1d
    :try_start_26
    const-string v2, "sl"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1f

    const/4 v2, 0x0

    :goto_17
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1f

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "pan"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1e

    sget-object v4, Ldef/arz;->bFp:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_26} :catch_13

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :catch_13
    move-exception p0

    :try_start_27
    const-string v2, "AuthUtil"

    const-string v3, "loadConfigData_otherServiceList"

    invoke-static {p0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_27} :catch_16

    :cond_1f
    :try_start_28
    iget-object p0, p1, Ldef/ass$b;->bGA:Lorg/json/JSONObject;

    if-eqz p0, :cond_20

    const-string v2, "able"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Ldef/arz;->bDR:Z

    if-eqz v2, :cond_20

    const-string v2, "c"

    sget v3, Ldef/arz;->bFq:I

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Ldef/arz;->bFq:I
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_28} :catch_14

    goto :goto_18

    :catch_14
    move-exception p0

    :try_start_29
    const-string v2, "AuthUtil"

    const-string v3, "loadConfigData_gpsGeoAble"

    invoke-static {p0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_29} :catch_16

    :cond_20
    :goto_18
    :try_start_2a
    iget-object p0, p1, Ldef/ass$b;->bGz:Lorg/json/JSONObject;

    if-eqz p0, :cond_21

    const-string p1, "ht"

    const/16 v2, 0x1e

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v2, 0x3c

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit16 p1, p1, 0x3e8

    sput p1, Ldef/arz;->bFr:I

    const-string p1, "at"

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit16 p1, p1, 0x3e8

    sput p1, Ldef/arz;->bFs:I

    const-string p1, "ila"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-boolean p1, Ldef/arz;->bDT:Z

    invoke-static {p0, p1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Ldef/arz;->bDT:Z
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_2a} :catch_15

    goto :goto_19

    :catch_15
    move-exception p0

    :try_start_2b
    const-string p1, "AuthUtil"

    const-string v2, "loadConfigData_hotUpdate"

    invoke-static {p0, p1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_2b} :catch_16

    :cond_21
    :goto_19
    return v0

    :catch_16
    return v1
.end method

.method public static b()I
    .locals 1

    sget v0, Ldef/arz;->l:I

    return v0
.end method

.method public static b(J)Z
    .locals 6

    sget-boolean v0, Ldef/arz;->bFj:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Ldef/asf;->a()J

    move-result-wide v2

    sub-long/2addr v2, p0

    sget-wide p0, Ldef/arz;->bDL:J

    const-wide/16 v4, 0x0

    cmp-long v0, p0, v4

    if-ltz v0, :cond_2

    sget-wide p0, Ldef/arz;->bDL:J

    cmp-long v0, v2, p0

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static b(Landroid/content/Context;)Z
    .locals 8

    sget-boolean v0, Ldef/arz;->v:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget v0, Ldef/arz;->w:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq v0, v2, :cond_4

    sget-wide v4, Ldef/arz;->x:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "pref"

    const-string v2, "nowtime"

    invoke-static {p0, v0, v2, v6, v7}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sget-wide v6, Ldef/arz;->x:J

    invoke-static {v6, v7, v4, v5}, Ldef/asf;->s(JJ)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Ldef/arz;->bU(Landroid/content/Context;)V

    const-string v0, "pref"

    const-string v1, "count"

    invoke-static {p0, v0, v1, v3}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v3

    :cond_2
    const-string v0, "pref"

    const-string v2, "count"

    invoke-static {p0, v0, v2, v1}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sget v2, Ldef/arz;->w:I

    if-ge v0, v2, :cond_3

    add-int/2addr v0, v3

    const-string v1, "pref"

    const-string v2, "count"

    invoke-static {p0, v1, v2, v0}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v3

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v3
.end method

.method public static declared-synchronized bR(Landroid/content/Context;)Z
    .locals 12

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Ldef/arz;->bFh:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    :cond_0
    :try_start_1
    sget v1, Ldef/arz;->s:I

    if-lez v1, :cond_6

    sget v1, Ldef/arz;->r:I

    if-lez v1, :cond_6

    sget v1, Ldef/arz;->s:I

    sget v3, Ldef/arz;->r:I

    if-le v1, v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "abcd"

    const-string v3, "lct"

    const-wide/16 v4, 0x0

    invoke-static {p0, v1, v3, v4, v5}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v6

    const-string v1, "abcd"

    const-string v3, "lst"

    invoke-static {p0, v1, v3, v4, v5}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v8

    cmp-long v1, v8, v6

    if-gez v1, :cond_2

    const-string v1, "abcd"

    const-string v3, "lct"

    invoke-static {p0, v1, v3, v8, v9}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v2

    :cond_2
    const/4 v1, 0x0

    sub-long v6, v8, v6

    const-wide/32 v10, 0x5265c00

    cmp-long v1, v6, v10

    if-lez v1, :cond_3

    :try_start_2
    const-string v1, "abcd"

    const-string v5, "lct"

    invoke-static {p0, v1, v5, v8, v9}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    const-string v1, "abcd"

    const-string v5, "t"

    invoke-static {p0, v1, v5, v2}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_3
    const/4 v1, 0x0

    sub-long v3, v8, v3

    sget v1, Ldef/arz;->q:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-gez v1, :cond_4

    monitor-exit v0

    return v2

    :cond_4
    :try_start_3
    const-string v1, "abcd"

    const-string v3, "t"

    invoke-static {p0, v1, v3, v2}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    add-int/2addr v1, v3

    sget v4, Ldef/arz;->r:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-le v1, v4, :cond_5

    monitor-exit v0

    return v2

    :cond_5
    :try_start_4
    const-string v2, "abcd"

    const-string v4, "lst"

    invoke-static {p0, v2, v4, v8, v9}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    const-string v2, "abcd"

    const-string v4, "t"

    invoke-static {p0, v2, v4, v1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return v3

    :cond_6
    :goto_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static bU(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    const-string v0, "pref"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "nowtime"

    sget-wide v2, Ldef/arz;->x:J

    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "count"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-static {p0}, Ldef/arz$a;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "AuthUtil"

    const-string v1, "resetPrefsBind"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static bV(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    const-string v0, "pref"

    const-string v1, "exception"

    const/4 v2, 0x1

    invoke-static {p0, v0, v1, v2}, Ldef/arz$a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Ldef/arz;->t:Z

    invoke-static {p0}, Ldef/arz;->f(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "AuthUtil"

    const-string v2, "loadLastAbleState p1"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    :try_start_1
    const-string v0, "pref"

    const-string v1, "oAble"

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Ldef/arz$a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Ldef/arz;->N:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p0

    const-string v0, "AuthUtil"

    const-string v1, "loadLastAbleState p2"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized bW(Landroid/content/Context;)Z
    .locals 12

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Ldef/arz;->R:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    sget v1, Ldef/arz;->T:I

    if-eqz v1, :cond_b

    sget v1, Ldef/arz;->bFo:I

    if-eqz v1, :cond_b

    sget-wide v3, Ldef/arz;->bFn:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_b

    sget v1, Ldef/arz;->T:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    sget v1, Ldef/arz;->T:I

    sget v4, Ldef/arz;->bFo:I

    if-ge v1, v4, :cond_0

    goto/16 :goto_1

    :cond_0
    sget-object v1, Ldef/arz;->bFp:Ljava/util/List;

    if-eqz v1, :cond_2

    sget-object v1, Ldef/arz;->bFp:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    sget-object v1, Ldef/arz;->bFp:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v4}, Ldef/asf;->x(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    monitor-exit v0

    return v2

    :cond_2
    :try_start_1
    sget v1, Ldef/arz;->T:I

    const/4 v4, 0x1

    if-ne v1, v3, :cond_3

    sget v1, Ldef/arz;->bFo:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v1, v3, :cond_3

    monitor-exit v0

    return v4

    :cond_3
    :try_start_2
    const-string v1, "pref"

    const-string v7, "ots"

    invoke-static {p0, v1, v7, v5, v6}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v7

    const-string v1, "pref"

    const-string v9, "otsh"

    invoke-static {p0, v1, v9, v5, v6}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v5

    const-string v1, "pref"

    const-string v9, "otn"

    invoke-static {p0, v1, v9, v2}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const-string v9, "pref"

    const-string v10, "otnh"

    invoke-static {p0, v9, v10, v2}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    sget v10, Ldef/arz;->T:I

    if-eq v10, v3, :cond_7

    sget-wide v10, Ldef/arz;->bFn:J

    invoke-static {v10, v11, v7, v8}, Ldef/asf;->s(JJ)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v7, :cond_4

    :try_start_3
    const-string v1, "pref"

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "ots"

    sget-wide v5, Ldef/arz;->bFn:J

    invoke-interface {v1, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v3, "otsh"

    sget-wide v5, Ldef/arz;->bFn:J

    invoke-interface {v1, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v3, "otn"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "otnh"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-static {v1}, Ldef/arz$a;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_4
    const-string v2, "AuthUtil"

    const-string v3, "resetPrefsBind"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const-string v1, "pref"

    const-string v2, "otn"

    invoke-static {p0, v1, v2, v4}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "pref"

    const-string v2, "otnh"

    invoke-static {p0, v1, v2, v4}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return v4

    :cond_4
    :try_start_5
    sget v7, Ldef/arz;->T:I

    if-ge v1, v7, :cond_7

    sget v7, Ldef/arz;->bFo:I

    if-ne v7, v3, :cond_5

    add-int/2addr v1, v4

    const-string v3, "pref"

    const-string v5, "otn"

    invoke-static {p0, v3, v5, v1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "pref"

    const-string v3, "otnh"

    invoke-static {p0, v1, v3, v2}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit v0

    return v4

    :cond_5
    :try_start_6
    sget-wide v7, Ldef/arz;->bFn:J

    invoke-static {v7, v8, v5, v6}, Ldef/asf;->a(JJ)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v2, "pref"

    const-string v3, "otsh"

    sget-wide v5, Ldef/arz;->bFn:J

    invoke-static {p0, v2, v3, v5, v6}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    add-int/2addr v1, v4

    const-string v2, "pref"

    const-string v3, "otn"

    invoke-static {p0, v2, v3, v1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "pref"

    const-string v2, "otnh"

    invoke-static {p0, v1, v2, v4}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit v0

    return v4

    :cond_6
    :try_start_7
    sget v7, Ldef/arz;->bFo:I

    if-ge v9, v7, :cond_7

    add-int/2addr v1, v4

    add-int/2addr v9, v4

    const-string v2, "pref"

    const-string v3, "otn"

    invoke-static {p0, v2, v3, v1}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "pref"

    const-string v2, "otnh"

    invoke-static {p0, v1, v2, v9}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit v0

    return v4

    :cond_7
    :try_start_8
    sget v1, Ldef/arz;->T:I

    if-ne v1, v3, :cond_a

    const-string v1, "pref"

    const-string v7, "otn"

    invoke-static {p0, v1, v7, v2}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    sget v1, Ldef/arz;->bFo:I

    if-ne v1, v3, :cond_8

    const-string v1, "pref"

    const-string v3, "otnh"

    invoke-static {p0, v1, v3, v2}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    monitor-exit v0

    return v4

    :cond_8
    :try_start_9
    sget-wide v7, Ldef/arz;->bFn:J

    invoke-static {v7, v8, v5, v6}, Ldef/asf;->a(JJ)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "pref"

    const-string v2, "otsh"

    sget-wide v5, Ldef/arz;->bFn:J

    invoke-static {p0, v1, v2, v5, v6}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    const-string v1, "pref"

    const-string v2, "otnh"

    invoke-static {p0, v1, v2, v4}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit v0

    return v4

    :cond_9
    :try_start_a
    sget v1, Ldef/arz;->bFo:I

    if-ge v9, v1, :cond_a

    add-int/2addr v9, v4

    const-string v1, "pref"

    const-string v2, "otnh"

    invoke-static {p0, v1, v2, v9}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    monitor-exit v0

    return v4

    :cond_a
    monitor-exit v0

    return v2

    :cond_b
    :goto_1
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static c()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->m:Z

    return v0
.end method

.method public static c(Landroid/content/Context;)Z
    .locals 8

    sget-boolean v0, Ldef/arz;->z:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget v0, Ldef/arz;->A:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq v0, v2, :cond_4

    sget-wide v4, Ldef/arz;->bFg:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "pref"

    const-string v2, "pushSerTime"

    invoke-static {p0, v0, v2, v6, v7}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sget-wide v6, Ldef/arz;->bFg:J

    invoke-static {v6, v7, v4, v5}, Ldef/asf;->s(JJ)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Ldef/arz;->i(Landroid/content/Context;)V

    const-string v0, "pref"

    const-string v1, "pushCount"

    invoke-static {p0, v0, v1, v3}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v3

    :cond_2
    const-string v0, "pref"

    const-string v2, "pushCount"

    invoke-static {p0, v0, v2, v1}, Ldef/arz$a;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sget v2, Ldef/arz;->A:I

    if-ge v0, v2, :cond_3

    add-int/2addr v0, v3

    const-string v1, "pref"

    const-string v2, "pushCount"

    invoke-static {p0, v1, v2, v0}, Ldef/arz$a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return v3

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v3
.end method

.method public static d()I
    .locals 1

    sget v0, Ldef/arz;->n:I

    return v0
.end method

.method private static e(Lorg/json/JSONObject;Ljava/lang/String;)Ldef/arz$a;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Ldef/arz$a;

    invoke-direct {p1}, Ldef/arz$a;-><init>()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v0, "b"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p1, Ldef/arz$a;->a:Z

    const-string v0, "t"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/arz$a;->b:Ljava/lang/String;

    const-string v0, "st"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ldef/ass;->a(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p1, Ldef/arz$a;->c:Z

    const-string v0, "i"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, p1, Ldef/arz$a;->d:I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    move-object p1, v0

    :goto_0
    const-string v0, "AuthUtil"

    const-string v1, "getLocateObj"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    move-object p1, v0

    :goto_1
    return-object p1
.end method

.method public static e()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->o:Z

    return v0
.end method

.method public static declared-synchronized f(Landroid/content/Context;)V
    .locals 3

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    const-string v1, "loc"

    invoke-static {v1}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v1

    sget-boolean v2, Ldef/arz;->t:Z

    invoke-virtual {v1, v2}, Ldef/ast;->a(Z)V

    invoke-static {p0, v1}, Ldef/aph;->a(Landroid/content/Context;Ldef/ast;)Ldef/aph;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :catch_0
    monitor-exit v0

    return-void
.end method

.method public static f()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->p:Z

    sput-boolean v0, Ldef/are;->a:Z

    sget-boolean v0, Ldef/arz;->p:Z

    return v0
.end method

.method public static g()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static h()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static i()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->c:Ljava/lang/String;

    return-object v0
.end method

.method private static i(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    const-string v0, "pref"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pushSerTime"

    sget-wide v2, Ldef/arz;->bFg:J

    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "pushCount"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-static {p0}, Ldef/arz$a;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "AuthUtil"

    const-string v1, "resetPrefsBind"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static j()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->d:Ljava/lang/String;

    return-object v0
.end method

.method public static k()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->e:Ljava/lang/String;

    return-object v0
.end method

.method public static l()Ljava/lang/String;
    .locals 1

    sget-object v0, Ldef/arz;->f:Ljava/lang/String;

    return-object v0
.end method

.method public static p()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->u:Z

    return v0
.end method

.method public static declared-synchronized s()I
    .locals 2

    const-class v0, Ldef/arz;

    monitor-enter v0

    :try_start_0
    sget v1, Ldef/arz;->L:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static t()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->bFk:Z

    return v0
.end method

.method public static w()Z
    .locals 1

    sget-boolean v0, Ldef/arz;->bDR:Z

    return v0
.end method
