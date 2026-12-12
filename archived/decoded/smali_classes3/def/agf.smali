.class public Ldef/agf;
.super Ljava/lang/Object;
.source "AspectRatio.java"


# static fields
.field public static final bmw:Ldef/agf;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Ldef/agf;

    const/16 v1, 0xff

    invoke-direct {v0, v1}, Ldef/agf;-><init>(I)V

    sput-object v0, Ldef/agf;->bmw:Ldef/agf;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput p1, p0, Ldef/agf;->value:I

    return-void
.end method

.method public static hi(I)Ldef/agf;
    .locals 1

    .line 41
    sget-object v0, Ldef/agf;->bmw:Ldef/agf;

    iget v0, v0, Ldef/agf;->value:I

    if-ne p0, v0, :cond_0

    .line 42
    sget-object p0, Ldef/agf;->bmw:Ldef/agf;

    return-object p0

    .line 44
    :cond_0
    new-instance v0, Ldef/agf;

    invoke-direct {v0, p0}, Ldef/agf;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 48
    iget v0, p0, Ldef/agf;->value:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AspectRatio{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "value="

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/agf;->value:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
