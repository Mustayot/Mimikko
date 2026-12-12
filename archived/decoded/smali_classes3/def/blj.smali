.class public Ldef/blj;
.super Ljava/lang/Object;
.source "FeedbackDetailWrapModel.java"


# instance fields
.field public content:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "content"
    .end annotation
.end field

.field public createTime:J
    .annotation runtime Ldef/zt;
        value = "createTime"
    .end annotation
.end field

.field public dnB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "attachment"
    .end annotation
.end field

.field public dnE:I
    .annotation runtime Ldef/zt;
        value = "issueIid"
    .end annotation
.end field

.field public dnM:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "phoneNumber"
    .end annotation
.end field

.field public dnN:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "qqNumber"
    .end annotation
.end field

.field public dnO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "issueLabels"
    .end annotation
.end field

.field public email:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "email"
    .end annotation
.end field

.field public state:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "issueState"
    .end annotation
.end field

.field public title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "issueTitle"
    .end annotation
.end field

.field public updateTime:J
    .annotation runtime Ldef/zt;
        value = "updateTime"
    .end annotation
.end field

.field public userId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "userId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
