.class public final Ldef/aqs;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aqs$a;
    }
.end annotation


# instance fields
.field private bDk:Ldef/aqt;

.field private bDl:Ldef/aqv;


# direct methods
.method public constructor <init>(Ldef/aqv;)V
    .locals 6

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Ldef/aqs;-><init>(Ldef/aqv;JJ)V

    return-void
.end method

.method private constructor <init>(Ldef/aqv;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/aqs;->bDl:Ldef/aqv;

    iget-object p2, p1, Ldef/aqv;->bDr:Ljava/net/Proxy;

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Ldef/aqv;->bDr:Ljava/net/Proxy;

    :goto_0
    new-instance p2, Ldef/aqt;

    iget-object p3, p0, Ldef/aqs;->bDl:Ldef/aqv;

    iget p3, p3, Ldef/aqv;->c:I

    iget-object p4, p0, Ldef/aqs;->bDl:Ldef/aqv;

    iget p4, p4, Ldef/aqv;->d:I

    invoke-direct {p2, p3, p4, p1}, Ldef/aqt;-><init>(IILjava/net/Proxy;)V

    iput-object p2, p0, Ldef/aqs;->bDk:Ldef/aqt;

    iget-object p1, p0, Ldef/aqs;->bDk:Ldef/aqt;

    const-wide/16 p2, -0x1

    invoke-virtual {p1, p2, p3}, Ldef/aqt;->b(J)V

    iget-object p1, p0, Ldef/aqs;->bDk:Ldef/aqt;

    const-wide/16 p2, 0x0

    invoke-virtual {p1, p2, p3}, Ldef/aqt;->a(J)V

    return-void
.end method


# virtual methods
.method public final a(Ldef/aqs$a;)V
    .locals 4

    iget-object v0, p0, Ldef/aqs;->bDk:Ldef/aqt;

    iget-object v1, p0, Ldef/aqs;->bDl:Ldef/aqv;

    invoke-virtual {v1}, Ldef/aqv;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ldef/aqs;->bDl:Ldef/aqv;

    invoke-virtual {v2}, Ldef/aqv;->a()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Ldef/aqs;->bDl:Ldef/aqv;

    invoke-virtual {v3}, Ldef/aqv;->c()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, p1}, Ldef/aqt;->a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ldef/aqs$a;)V

    return-void
.end method
