.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;
.super Ljava/lang/Object;
.source "ReSignBean.java"


# static fields
.field public static final STATUS_NONE:I = 0x0

.field public static final bWS:I = 0x1

.field public static final bWT:I = 0x2

.field public static final bWU:I = 0x3


# instance fields
.field private bWV:I

.field private status:I

.field private timeStamp:J


# direct methods
.method public constructor <init>(JII)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->status:I

    .line 20
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->timeStamp:J

    .line 21
    iput p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->bWV:I

    .line 22
    iput p4, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->status:I

    return-void
.end method


# virtual methods
.method public acu()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->bWV:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->status:I

    return v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->timeStamp:J

    return-wide v0
.end method

.method public jY(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->bWV:I

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->status:I

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->timeStamp:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReSignBean{timeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->timeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dayStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->bWV:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
