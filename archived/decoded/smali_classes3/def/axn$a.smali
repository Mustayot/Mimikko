.class public Ldef/axn$a;
.super Ljava/lang/Object;
.source "MimikkoBackupManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/axn$a$a;,
        Ldef/axn$a$b;
    }
.end annotation


# instance fields
.field ceB:Ldef/axm;

.field ceO:Ldef/axn;

.field ceP:Ldef/axn$a$a;


# direct methods
.method public constructor <init>(Ldef/axn;)V
    .locals 0

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-object p1, p0, Ldef/axn$a;->ceO:Ldef/axn;

    return-void
.end method


# virtual methods
.method public a(Ldef/axn$a$a;)V
    .locals 0

    .line 168
    iput-object p1, p0, Ldef/axn$a;->ceP:Ldef/axn$a$a;

    return-void
.end method

.method public aeY()V
    .locals 2

    .line 176
    new-instance v0, Ldef/axn$a$b;

    invoke-direct {v0, p0}, Ldef/axn$a$b;-><init>(Ldef/axn$a;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Ldef/axn$a$b;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public ago()Ldef/axm;
    .locals 1

    .line 160
    iget-object v0, p0, Ldef/axn$a;->ceB:Ldef/axm;

    return-object v0
.end method

.method public agz()Ldef/axn$a$a;
    .locals 1

    .line 164
    iget-object v0, p0, Ldef/axn$a;->ceP:Ldef/axn$a$a;

    return-object v0
.end method
