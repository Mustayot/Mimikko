.class public Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;
.super Ljava/lang/Object;
.source "TimeBean.java"


# instance fields
.field private beginHour:I

.field private beginMinute:I

.field private code:Ljava/lang/String;

.field private endHour:I

.field private endMinute:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIIILjava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginHour:I

    .line 18
    iput p2, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginMinute:I

    .line 19
    iput p3, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endHour:I

    .line 20
    iput p4, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endMinute:I

    .line 21
    iput-object p5, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBeginHour()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginHour:I

    return v0
.end method

.method public getBeginMinute()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginMinute:I

    return v0
.end method

.method public getCode()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getEndHour()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endHour:I

    return v0
.end method

.method public getEndMinute()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endMinute:I

    return v0
.end method

.method public setBeginHour(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginHour:I

    return-void
.end method

.method public setBeginMinute(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->beginMinute:I

    return-void
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setEndHour(I)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endHour:I

    return-void
.end method

.method public setEndMinute(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->endMinute:I

    return-void
.end method
