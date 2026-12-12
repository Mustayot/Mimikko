.class public Lcom/mimikko/live2d/framework/a;
.super Ljava/lang/Object;
.source "HitArea.java"


# static fields
.field public static final TAP:I = 0x1

.field public static final bMC:I = 0x2


# instance fields
.field private action:I

.field private actionName:Ljava/lang/String;

.field private bMD:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/mimikko/live2d/framework/a;->action:I

    .line 20
    iput-object p2, p0, Lcom/mimikko/live2d/framework/a;->actionName:Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lcom/mimikko/live2d/framework/a;->bMD:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public XX()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mimikko/live2d/framework/a;->bMD:Ljava/lang/String;

    return-object v0
.end method

.method public eI(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/mimikko/live2d/framework/a;->bMD:Ljava/lang/String;

    return-void
.end method

.method public getAction()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/live2d/framework/a;->action:I

    return v0
.end method

.method public getActionName()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/live2d/framework/a;->actionName:Ljava/lang/String;

    return-object v0
.end method

.method public setAction(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/live2d/framework/a;->action:I

    return-void
.end method

.method public setActionName(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mimikko/live2d/framework/a;->actionName:Ljava/lang/String;

    return-void
.end method
