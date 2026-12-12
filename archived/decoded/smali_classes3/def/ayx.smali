.class public Ldef/ayx;
.super Ljava/lang/Object;
.source "MimikkoInvalidAppWidgetsFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ayx$a;
    }
.end annotation


# static fields
.field private static volatile csF:Ldef/ayx; = null

.field private static final csI:Ljava/lang/String; = "huawei"


# instance fields
.field private csG:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ldef/ayx$a;",
            ">;"
        }
    .end annotation
.end field

.field private csH:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Ldef/ayx;->csG:Ljava/util/HashMap;

    .line 18
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    .line 19
    iget-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 20
    iget-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    .line 22
    :cond_0
    iget-object v0, p0, Ldef/ayx;->csG:Ljava/util/HashMap;

    const-string v1, "huawei"

    new-instance v2, Ldef/ayw;

    invoke-direct {v2}, Ldef/ayw;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static alY()Ldef/ayx;
    .locals 2

    .line 26
    sget-object v0, Ldef/ayx;->csF:Ldef/ayx;

    if-nez v0, :cond_1

    .line 27
    const-class v0, Ldef/ayx;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Ldef/ayx;->csF:Ldef/ayx;

    if-nez v1, :cond_0

    .line 29
    new-instance v1, Ldef/ayx;

    invoke-direct {v1}, Ldef/ayx;-><init>()V

    sput-object v1, Ldef/ayx;->csF:Ldef/ayx;

    .line 31
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 34
    :cond_1
    :goto_0
    sget-object v0, Ldef/ayx;->csF:Ldef/ayx;

    return-object v0
.end method


# virtual methods
.method public gA(Ljava/lang/String;)Z
    .locals 2

    .line 38
    iget-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ayx;->csH:Ljava/lang/String;

    const-string v1, "huawei"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Ldef/ayx;->csG:Ljava/util/HashMap;

    const-string v1, "huawei"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ayx$a;

    invoke-interface {v0, p1}, Ldef/ayx$a;->gz(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
