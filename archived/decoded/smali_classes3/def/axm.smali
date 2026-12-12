.class public Ldef/axm;
.super Ljava/lang/Object;
.source "Meta.java"


# static fields
.field public static final FILE_NAME:Ljava/lang/String; = "lcbkp"

.field private static final TAG:Ljava/lang/String; = "Meta"

.field private static final XC:I = 0x2

.field private static final Xw:I = 0x0

.field private static final ceE:I = 0x1

.field private static final ceF:I = 0x2

.field private static final ceG:I = 0x3


# instance fields
.field private ceH:I

.field private ceI:Ljava/lang/String;

.field private mName:Ljava/lang/String;

.field private mVersion:I


# direct methods
.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Ldef/axm;->mVersion:I

    .line 34
    iput-object p2, p0, Ldef/axm;->mName:Ljava/lang/String;

    .line 35
    iput p3, p0, Ldef/axm;->ceH:I

    .line 36
    iput-object p4, p0, Ldef/axm;->ceI:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    .line 29
    invoke-direct {p0, v0, p1, p2, p3}, Ldef/axm;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static fW(Ljava/lang/String;)Ldef/axm;
    .locals 4

    .line 70
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 71
    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->getInt(I)I

    move-result p0

    const/4 v1, 0x1

    .line 72
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    .line 73
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    const/4 v3, 0x3

    .line 74
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 75
    new-instance v3, Ldef/axm;

    invoke-direct {v3, p0, v1, v2, v0}, Ldef/axm;-><init>(ILjava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception p0

    const-string v0, "Meta"

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fromString "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public aeL()I
    .locals 1

    .line 48
    iget v0, p0, Ldef/axm;->ceH:I

    return v0
.end method

.method public agj()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/axm;->ceI:Ljava/lang/String;

    return-object v0
.end method

.method public fV(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Ldef/axm;->ceI:Ljava/lang/String;

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Ldef/axm;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .line 56
    iget v0, p0, Ldef/axm;->mVersion:I

    return v0
.end method

.method public kt(I)V
    .locals 0

    .line 60
    iput p1, p0, Ldef/axm;->ceH:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/axm;->mName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 84
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x2

    .line 85
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Ldef/axm;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    iget v2, p0, Ldef/axm;->ceH:I

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Ldef/axm;->ceI:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 86
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
