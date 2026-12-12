.class public Ljp/live2d/Live2D;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/Live2D$DrawMethodVersion;
    }
.end annotation


# static fields
.field static b:Z = false

.field static c:I = 0x0

.field public static dLA:Z = false

.field public static dLB:Z = false

.field public static dLC:Z = false

.field public static dLD:Z = false

.field public static dLE:Z = false

.field public static dLF:Z = false

.field public static dLG:I = 0x0

.field public static dLH:I = 0x0

.field public static dLI:I = 0x0

.field public static dLJ:I = 0x0

.field public static dLK:I = 0x0

.field public static dLL:I = 0x0

.field public static dLM:I = 0x0

.field public static dLN:I = 0x0

.field static dLO:Ljp/live2d/Live2D$DrawMethodVersion; = null

.field private static final dLr:Ljava/lang/Boolean;

.field private static final dLs:Ljava/lang/Boolean;

.field public static final dLt:Ljava/lang/String; = "2.0.06"

.field public static final dLu:I = 0xbebc200

.field public static dLv:Z

.field public static dLw:Z

.field public static dLx:Z

.field public static dLy:Z

.field public static dLz:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Ljp/live2d/Live2D;->dLr:Ljava/lang/Boolean;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Ljp/live2d/Live2D;->dLs:Ljava/lang/Boolean;

    const/4 v1, 0x1

    sput-boolean v1, Ljp/live2d/Live2D;->dLv:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLw:Z

    sput-boolean v0, Ljp/live2d/Live2D;->dLx:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLy:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLz:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLA:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLB:Z

    sput-boolean v1, Ljp/live2d/Live2D;->dLC:Z

    sput-boolean v0, Ljp/live2d/Live2D;->dLD:Z

    sput-boolean v0, Ljp/live2d/Live2D;->dLE:Z

    sput-boolean v0, Ljp/live2d/Live2D;->dLF:Z

    sput v0, Ljp/live2d/Live2D;->dLG:I

    const/16 v0, 0x3e8

    sput v0, Ljp/live2d/Live2D;->dLH:I

    const/16 v0, 0x3e9

    sput v0, Ljp/live2d/Live2D;->dLI:I

    const/16 v0, 0x44c

    sput v0, Ljp/live2d/Live2D;->dLJ:I

    const/16 v0, 0x7d0

    sput v0, Ljp/live2d/Live2D;->dLK:I

    const/16 v0, 0x7d1

    sput v0, Ljp/live2d/Live2D;->dLL:I

    const/16 v0, 0x7d2

    sput v0, Ljp/live2d/Live2D;->dLM:I

    const/16 v0, 0xfa0

    sput v0, Ljp/live2d/Live2D;->dLN:I

    sget-object v0, Ljp/live2d/Live2D$DrawMethodVersion;->DEFAULT_2_1:Ljp/live2d/Live2D$DrawMethodVersion;

    sput-object v0, Ljp/live2d/Live2D;->dLO:Ljp/live2d/Live2D$DrawMethodVersion;

    sput-boolean v1, Ljp/live2d/Live2D;->b:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljp/live2d/Live2D$DrawMethodVersion;)V
    .locals 0

    sput-object p0, Ljp/live2d/Live2D;->dLO:Ljp/live2d/Live2D$DrawMethodVersion;

    return-void
.end method

.method public static aLo()Ljava/lang/String;
    .locals 1

    const-string v0, "2.0.06"

    return-object v0
.end method

.method public static aLp()I
    .locals 1

    const v0, 0xbebc200

    return v0
.end method

.method public static aLq()Ljp/live2d/Live2D$DrawMethodVersion;
    .locals 1

    sget-object v0, Ljp/live2d/Live2D;->dLO:Ljp/live2d/Live2D$DrawMethodVersion;

    return-object v0
.end method

.method public static getError()I
    .locals 2

    sget v0, Ljp/live2d/Live2D;->c:I

    const/4 v1, 0x0

    sput v1, Ljp/live2d/Live2D;->c:I

    return v0
.end method

.method public static init()V
    .locals 5

    sget-boolean v0, Ljp/live2d/Live2D;->b:Z

    if-eqz v0, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Live2D version %s "

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "2.0.06"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sput-boolean v4, Ljp/live2d/Live2D;->b:Z

    sget-object v0, Ljp/live2d/Live2D;->dLr:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "for Android\n"

    :goto_0
    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_1

    :cond_0
    sget-object v0, Ljp/live2d/Live2D;->dLs:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "for JOGL\n"

    goto :goto_0

    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "for Java\n"

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public static qV(I)V
    .locals 0

    sput p0, Ljp/live2d/Live2D;->c:I

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 0

    invoke-static {}, Ldef/buq;->aLF()V

    return-void
.end method
