.class Ldef/bku$a;
.super Ljava/lang/Object;
.source "CustomSchemaUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bku;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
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

.field final synthetic dfL:Ldef/bku;

.field private oldAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/bku;Ljava/util/List;Ljava/util/Set;)V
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

    .line 148
    iput-object p1, p0, Ldef/bku$a;->dfL:Ldef/bku;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldef/bku$a;->oldAttributes:Ljava/util/List;

    .line 146
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldef/bku$a;->attributes:Ljava/util/List;

    .line 149
    iget-object p1, p0, Ldef/bku$a;->oldAttributes:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 150
    iget-object p1, p0, Ldef/bku$a;->attributes:Ljava/util/List;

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

    .line 166
    iget-object v0, p0, Ldef/bku$a;->attributes:Ljava/util/List;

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

    .line 154
    iget-object v0, p0, Ldef/bku$a;->oldAttributes:Ljava/util/List;

    return-object v0
.end method

.method public oldAttrString()Ljava/lang/String;
    .locals 2

    const-string v0, ","

    .line 158
    iget-object v1, p0, Ldef/bku$a;->oldAttributes:Ljava/util/List;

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

    .line 170
    iput-object p1, p0, Ldef/bku$a;->attributes:Ljava/util/List;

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

    .line 162
    iput-object p1, p0, Ldef/bku$a;->oldAttributes:Ljava/util/List;

    return-void
.end method
