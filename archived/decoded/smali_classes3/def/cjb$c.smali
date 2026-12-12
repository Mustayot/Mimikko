.class public Ldef/cjb$c;
.super Ldef/cjb$a;
.source "WhereCondition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cjb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field protected final string:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 147
    invoke-direct {p0}, Ldef/cjb$a;-><init>()V

    .line 148
    iput-object p1, p0, Ldef/cjb$c;->string:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 152
    invoke-direct {p0, p2}, Ldef/cjb$a;-><init>(Ljava/lang/Object;)V

    .line 153
    iput-object p1, p0, Ldef/cjb$c;->string:Ljava/lang/String;

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 157
    invoke-direct {p0, p2}, Ldef/cjb$a;-><init>([Ljava/lang/Object;)V

    .line 158
    iput-object p1, p0, Ldef/cjb$c;->string:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public f(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 0

    .line 163
    iget-object p2, p0, Ldef/cjb$c;->string:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
