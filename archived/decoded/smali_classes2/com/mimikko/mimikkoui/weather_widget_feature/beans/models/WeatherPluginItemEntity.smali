.class public Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItem;
.source "WeatherPluginItemEntity.java"

# interfaces
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CHECKED_TIME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final COLOR:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final DATA:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            "Ljava/util/UUID;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $checkedTime_state:Lio/requery/proxy/PropertyState;

.field private $color_state:Lio/requery/proxy/PropertyState;

.field private $data_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private $name_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 25
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "id"

    const-class v2, Ljava/util/UUID;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$2;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$2;-><init>()V

    .line 27
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "id"

    .line 38
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$1;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$1;-><init>()V

    .line 39
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 50
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 51
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Ldef/bqg;

    invoke-direct {v3}, Ldef/bqg;-><init>()V

    .line 56
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->ID:Lio/requery/meta/n;

    .line 59
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "name"

    const-class v4, Landroid/content/ComponentName;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$4;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$4;-><init>()V

    .line 61
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "name"

    .line 72
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$3;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$3;-><init>()V

    .line 73
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 85
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 86
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 88
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Ldef/bkj;

    invoke-direct {v3}, Ldef/bkj;-><init>()V

    .line 89
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->NAME:Lio/requery/meta/n;

    .line 92
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "color"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$6;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$6;-><init>()V

    .line 94
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "color"

    .line 117
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$5;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$5;-><init>()V

    .line 118
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 129
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 130
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 131
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 132
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "0"

    .line 134
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->COLOR:Lio/requery/meta/n;

    .line 137
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "checkedTime"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;-><init>()V

    .line 139
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "checkedTime"

    .line 162
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$7;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$7;-><init>()V

    .line 163
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 174
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 175
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 176
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 178
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "0"

    .line 179
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->CHECKED_TIME:Lio/requery/meta/n;

    .line 182
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "data"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$10;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$10;-><init>()V

    .line 184
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "data"

    .line 195
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$9;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$9;-><init>()V

    .line 196
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 207
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 208
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 209
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 210
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->DATA:Lio/requery/meta/n;

    .line 214
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    const-string v4, "WeatherPlugin"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItem;

    .line 215
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 216
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 217
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 218
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 219
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 220
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$12;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$12;-><init>()V

    .line 221
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$11;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$11;-><init>()V

    .line 227
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->CHECKED_TIME:Lio/requery/meta/n;

    .line 233
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->DATA:Lio/requery/meta/n;

    .line 234
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->COLOR:Lio/requery/meta/n;

    .line 235
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->ID:Lio/requery/meta/n;

    .line 236
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->NAME:Lio/requery/meta/n;

    .line 237
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 238
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$TYPE:Lio/requery/meta/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 252
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItem;-><init>()V

    .line 250
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$name_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$name_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$color_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$color_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$checkedTime_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$checkedTime_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$data_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$data_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 297
    instance-of v0, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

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

.method public getCheckedTime()J
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->CHECKED_TIME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getColor()I
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->COLOR:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getData()Ljava/lang/String;
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->DATA:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/util/UUID;
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/UUID;

    return-object v0
.end method

.method public getName()Landroid/content/ComponentName;
    .locals 2

    .line 264
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->NAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ComponentName;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setCheckedTime(J)V
    .locals 2

    .line 284
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->CHECKED_TIME:Lio/requery/meta/n;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setColor(I)V
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->COLOR:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setData(Ljava/lang/String;)V
    .locals 2

    .line 292
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->DATA:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setId(Ljava/util/UUID;)V
    .locals 2

    .line 260
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setName(Landroid/content/ComponentName;)V
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->NAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 307
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
