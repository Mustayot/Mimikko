.class public Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;
.super Ljava/lang/Object;
.source "ScheduleTypeConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public convertToMapped(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;"
        }
    .end annotation

    .line 37
    invoke-static {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getTypeByCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;->convertToMapped(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;->convertToPersisted(Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public convertToPersisted(Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getCategory()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
            ">;"
        }
    .end annotation

    .line 16
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object v0
.end method

.method public getPersistedSize()Ljava/lang/Integer;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPersistedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 21
    const-class v0, Ljava/lang/String;

    return-object v0
.end method
