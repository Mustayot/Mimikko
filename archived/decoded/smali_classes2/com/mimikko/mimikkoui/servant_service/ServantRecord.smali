.class public Lcom/mimikko/mimikkoui/servant_service/ServantRecord;
.super Ljava/lang/Object;
.source "ServantRecord.java"


# instance fields
.field public recordTime:J

.field public servantId:Ljava/lang/String;

.field public servantWord:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantId:Ljava/lang/String;

    .line 17
    iput-wide p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->recordTime:J

    .line 18
    iput-object p4, p0, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantWord:Ljava/lang/String;

    return-void
.end method
