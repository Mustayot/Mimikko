.class public Lcom/mimikko/common/bean/b;
.super Ljava/lang/Object;
.source "HotKeyWord.java"


# instance fields
.field private CreationDate:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field

.field private bHM:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HotKeywordId"
    .end annotation
.end field

.field private bHN:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HotKeywordName"
    .end annotation
.end field

.field private bHO:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Editor"
    .end annotation
.end field

.field private bHP:J
    .annotation runtime Ldef/zt;
        value = "SearchTimes"
    .end annotation
.end field

.field private bHQ:Z
    .annotation runtime Ldef/zt;
        value = "Blocked"
    .end annotation
.end field

.field private bHR:I
    .annotation runtime Ldef/zt;
        value = "Index"
    .end annotation
.end field

.field private bHS:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "ChangeDate"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public XA()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/mimikko/common/bean/b;->bHQ:Z

    return v0
.end method

.method public Xy()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/common/bean/b;->bHM:Ljava/lang/String;

    return-object v0
.end method

.method public Xz()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/common/bean/b;->bHN:Ljava/lang/String;

    return-object v0
.end method

.method public et(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mimikko/common/bean/b;->bHM:Ljava/lang/String;

    return-void
.end method

.method public eu(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/common/bean/b;->bHN:Ljava/lang/String;

    return-void
.end method

.method public setBlocked(Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/mimikko/common/bean/b;->bHQ:Z

    return-void
.end method
