.class public Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lcom/mimikko/mimikkoui/schedule_library/beans/models/Schedule;
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CUSTOM_AUDIO:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final ENABLED:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARCELER:Ldef/bor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bor<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final REPEAT_WEEK:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final RING_TYPE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;",
            ">;"
        }
    .end annotation
.end field

.field public static final TIME_LONG:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE_EXTRA:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIBRATE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $customAudio_state:Lio/requery/proxy/PropertyState;

.field private $doc_state:Lio/requery/proxy/PropertyState;

.field private $enabled_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $repeatWeek_state:Lio/requery/proxy/PropertyState;

.field private $ringType_state:Lio/requery/proxy/PropertyState;

.field private $timeLong_state:Lio/requery/proxy/PropertyState;

.field private $typeExtra_state:Lio/requery/proxy/PropertyState;

.field private $type_state:Lio/requery/proxy/PropertyState;

.field private $vibrate_state:Lio/requery/proxy/PropertyState;

.field private customAudio:Ljava/lang/String;

.field private doc:Ljava/lang/String;

.field private enabled:Z

.field private id:Ljava/lang/Long;

.field private repeatWeek:I

.field private ringType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field private timeLong:J

.field private type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

.field private typeExtra:Ljava/lang/String;

.field private vibrate:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 31
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "id"

    const-class v2, Ljava/lang/Long;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$2;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$2;-><init>()V

    .line 33
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "getId"

    .line 44
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$1;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$1;-><init>()V

    .line 45
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 56
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 57
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 58
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 59
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 60
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 61
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ID:Lio/requery/meta/n;

    .line 64
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "ringType"

    const-class v4, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$4;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$4;-><init>()V

    .line 66
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getRingType"

    .line 77
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$3;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$3;-><init>()V

    .line 78
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "SERVANT"

    .line 94
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->RING_TYPE:Lio/requery/meta/n;

    .line 97
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "type"

    const-class v4, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$6;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$6;-><init>()V

    .line 99
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getType"

    .line 110
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$5;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$5;-><init>()V

    .line 111
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 122
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 123
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 124
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 125
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 126
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;-><init>()V

    .line 127
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    .line 130
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "doc"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$8;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$8;-><init>()V

    .line 132
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getDoc"

    .line 143
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$7;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$7;-><init>()V

    .line 144
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 155
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 156
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 157
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 158
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 159
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 160
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->DOC:Lio/requery/meta/n;

    .line 162
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "typeExtra"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$10;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$10;-><init>()V

    .line 164
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getTypeExtra"

    .line 175
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$9;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$9;-><init>()V

    .line 176
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 187
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 188
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 189
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 190
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 191
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 194
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "timeLong"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;-><init>()V

    .line 196
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getTimeLong"

    .line 217
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$11;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$11;-><init>()V

    .line 218
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 229
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 230
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 231
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 232
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 233
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 234
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TIME_LONG:Lio/requery/meta/n;

    .line 236
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "repeatWeek"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;-><init>()V

    .line 238
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getRepeatWeek"

    .line 259
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$13;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$13;-><init>()V

    .line 260
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 271
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 272
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 273
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 274
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 275
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->REPEAT_WEEK:Lio/requery/meta/n;

    .line 278
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "enabled"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$16;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$16;-><init>()V

    .line 280
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "isEnabled"

    .line 301
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$15;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$15;-><init>()V

    .line 302
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 313
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 314
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 315
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 316
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 317
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ENABLED:Lio/requery/meta/n;

    .line 320
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "vibrate"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;-><init>()V

    .line 322
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "isVibrate"

    .line 343
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$17;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$17;-><init>()V

    .line 344
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 355
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 356
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 357
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 358
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 359
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 360
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->VIBRATE:Lio/requery/meta/n;

    .line 362
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "customAudio"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$20;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$20;-><init>()V

    .line 364
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getCustomAudio"

    .line 375
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$19;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$19;-><init>()V

    .line 376
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 387
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 388
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 389
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 390
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 391
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 392
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->CUSTOM_AUDIO:Lio/requery/meta/n;

    .line 394
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string v4, "Schedule"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/Schedule;

    .line 395
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 396
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 397
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 398
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 399
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 400
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$22;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$22;-><init>()V

    .line 401
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$21;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$21;-><init>()V

    .line 407
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->REPEAT_WEEK:Lio/requery/meta/n;

    .line 413
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->RING_TYPE:Lio/requery/meta/n;

    .line 414
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TIME_LONG:Lio/requery/meta/n;

    .line 415
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->DOC:Lio/requery/meta/n;

    .line 416
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 417
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ENABLED:Lio/requery/meta/n;

    .line 418
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ID:Lio/requery/meta/n;

    .line 419
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    .line 420
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->VIBRATE:Lio/requery/meta/n;

    .line 421
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->CUSTOM_AUDIO:Lio/requery/meta/n;

    .line 422
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 423
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$TYPE:Lio/requery/meta/r;

    .line 425
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$23;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$23;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 437
    new-instance v0, Ldef/bor;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, v1}, Ldef/bor;-><init>(Lio/requery/meta/r;)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->PARCELER:Ldef/bor;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Long;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->id:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$timeLong_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$timeLong_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$102(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->id:Ljava/lang/Long;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->timeLong:J

    return-wide v0
.end method

.method static synthetic access$1102(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;J)J
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->timeLong:J

    return-wide p1
.end method

.method static synthetic access$1200(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$repeatWeek_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$repeatWeek_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->repeatWeek:I

    return p0
.end method

.method static synthetic access$1302(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->repeatWeek:I

    return p1
.end method

.method static synthetic access$1400(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$enabled_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$enabled_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->enabled:Z

    return p0
.end method

.method static synthetic access$1502(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->enabled:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$vibrate_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$vibrate_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->vibrate:Z

    return p0
.end method

.method static synthetic access$1702(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->vibrate:Z

    return p1
.end method

.method static synthetic access$1800(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$customAudio_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1802(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$customAudio_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1900(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->customAudio:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->customAudio:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$ringType_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$ringType_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$2100()Ldef/bor;
    .locals 1

    .line 30
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->PARCELER:Ldef/bor;

    return-object v0
.end method

.method static synthetic access$300(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ringType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ringType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$type_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$type_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$602(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$700(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->doc:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->doc:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$typeExtra_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$typeExtra_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$900(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->typeExtra:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->typeExtra:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 572
    instance-of v0, p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {p1, v0}, Lio/requery/proxy/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getCustomAudio()Ljava/lang/String;
    .locals 2

    .line 563
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->CUSTOM_AUDIO:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDoc()Ljava/lang/String;
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/Long;
    .locals 2

    .line 486
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getRepeatWeek()I
    .locals 2

    .line 536
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->REPEAT_WEEK:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 2

    .line 491
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->RING_TYPE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object v0
.end method

.method public getTimeLong()J
    .locals 2

    .line 527
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TIME_LONG:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object v0
.end method

.method public getTypeExtra()Ljava/lang/String;
    .locals 2

    .line 518
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEnabled()Z
    .locals 2

    .line 545
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ENABLED:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isVibrate()Z
    .locals 2

    .line 554
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->VIBRATE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setCustomAudio(Ljava/lang/String;)V
    .locals 2

    .line 567
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->CUSTOM_AUDIO:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setDoc(Ljava/lang/String;)V
    .locals 2

    .line 513
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 2

    .line 549
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ENABLED:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setRepeatWeek(I)V
    .locals 2

    .line 540
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->REPEAT_WEEK:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V
    .locals 2

    .line 495
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->RING_TYPE:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setTimeLong(J)V
    .locals 2

    .line 531
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TIME_LONG:Lio/requery/meta/n;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setType(Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V
    .locals 2

    .line 504
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setTypeExtra(Ljava/lang/String;)V
    .locals 2

    .line 522
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setVibrate(Z)V
    .locals 2

    .line 558
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->VIBRATE:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 592
    sget-object p2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->PARCELER:Ldef/bor;

    invoke-virtual {p2, p0, p1}, Ldef/bor;->a(Ljava/lang/Object;Landroid/os/Parcel;)V

    return-void
.end method
