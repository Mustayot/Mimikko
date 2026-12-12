.class Ldef/aaz$a;
.super Ljava/lang/Object;
.source "CencMp4TrackImplImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aaz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private baF:Ldef/tb;

.field private baG:Ldef/bmr;

.field private baH:Ldef/bmq;

.field final synthetic baI:Ldef/aaz;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 207
    const-class v0, Ldef/aaz;

    return-void
.end method

.method public constructor <init>(Ldef/aaz;Ldef/tb;)V
    .locals 0

    .line 212
    iput-object p1, p0, Ldef/aaz$a;->baI:Ldef/aaz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p2, p0, Ldef/aaz$a;->baF:Ldef/tb;

    return-void
.end method

.method static synthetic a(Ldef/aaz$a;)Ldef/bmq;
    .locals 0

    .line 210
    iget-object p0, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    return-object p0
.end method

.method static synthetic b(Ldef/aaz$a;)Ldef/bmr;
    .locals 0

    .line 209
    iget-object p0, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    return-object p0
.end method


# virtual methods
.method public JS()Ldef/bmr;
    .locals 1

    .line 217
    iget-object v0, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    return-object v0
.end method

.method public JT()Ldef/bmq;
    .locals 1

    .line 221
    iget-object v0, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    return-object v0
.end method

.method public JU()Ldef/aaz$a;
    .locals 5

    .line 225
    iget-object v0, p0, Ldef/aaz$a;->baF:Ldef/tb;

    const-class v1, Ldef/bmr;

    invoke-interface {v0, v1}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 226
    iget-object v1, p0, Ldef/aaz$a;->baF:Ldef/tb;

    const-class v2, Ldef/bmq;

    invoke-interface {v1, v2}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 228
    iput-object v2, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    .line 229
    iput-object v2, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    const/4 v2, 0x0

    .line 231
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    return-object p0

    .line 232
    :cond_0
    iget-object v3, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    if-nez v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmr;

    invoke-virtual {v3}, Ldef/bmr;->aDq()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    :cond_1
    const-string v3, "cenc"

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bmr;

    invoke-virtual {v4}, Ldef/bmr;->aDq()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 233
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmr;

    iput-object v3, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    goto :goto_1

    .line 234
    :cond_3
    iget-object v3, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    if-eqz v3, :cond_8

    iget-object v3, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    invoke-virtual {v3}, Ldef/bmr;->aDq()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8

    const-string v3, "cenc"

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bmr;

    invoke-virtual {v4}, Ldef/bmr;->aDq()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 235
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmr;

    iput-object v3, p0, Ldef/aaz$a;->baG:Ldef/bmr;

    .line 239
    :goto_1
    iget-object v3, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    if-nez v3, :cond_4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmq;

    invoke-virtual {v3}, Ldef/bmq;->aDq()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    :cond_4
    const-string v3, "cenc"

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bmq;

    invoke-virtual {v4}, Ldef/bmq;->aDq()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 240
    :cond_5
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmq;

    iput-object v3, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    goto :goto_2

    .line 241
    :cond_6
    iget-object v3, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    if-eqz v3, :cond_7

    iget-object v3, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    invoke-virtual {v3}, Ldef/bmq;->aDq()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    const-string v3, "cenc"

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bmq;

    invoke-virtual {v4}, Ldef/bmq;->aDq()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 242
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bmq;

    iput-object v3, p0, Ldef/aaz$a;->baH:Ldef/bmq;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 244
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Are there two cenc labeled saio?"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_8
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Are there two cenc labeled saiz?"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
