.class Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;
.super Ljava/lang/Object;
.source "CustomSchemaUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TableChange"
.end annotation


# instance fields
.field private attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation
.end field

.field private oldAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;Ljava/util/List;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/meta/a<",
            "**>;>;)V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->this$0:Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttributes:Ljava/util/List;

    .line 157
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->attributes:Ljava/util/List;

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttributes:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->attributes:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public getAttributes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->attributes:Ljava/util/List;

    return-object v0
.end method

.method public getOldAttributes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttributes:Ljava/util/List;

    return-object v0
.end method

.method public oldAttrString()Ljava/lang/String;
    .locals 2

    const-string v0, ","

    .line 169
    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAttributes(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/requery/meta/a;",
            ">;)V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->attributes:Ljava/util/List;

    return-void
.end method

.method public setOldAttributes(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttributes:Ljava/util/List;

    return-void
.end method
