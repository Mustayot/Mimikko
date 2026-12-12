.class public Ldef/aau;
.super Ljava/lang/Object;
.source "RequiresParseDetailAspect.java"


# annotations
.annotation runtime Ldef/cgb;
.end annotation


# static fields
.field public static final synthetic baA:Ldef/aau;

.field private static synthetic baz:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    :try_start_0
    invoke-static {}, Ldef/aau;->JI()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sput-object v0, Ldef/aau;->baz:Ljava/lang/Throwable;

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static JG()Ldef/aau;
    .locals 3

    .line 1
    sget-object v0, Ldef/aau;->baA:Ldef/aau;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/aau;->baA:Ldef/aau;

    return-object v0

    :cond_0
    new-instance v0, Ldef/cfs;

    sget-object v1, Ldef/aau;->baz:Ljava/lang/Throwable;

    const-string v2, "com.googlecode.mp4parser.RequiresParseDetailAspect"

    invoke-direct {v0, v2, v1}, Ldef/cfs;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static JH()Z
    .locals 1

    .line 1
    sget-object v0, Ldef/aau;->baA:Ldef/aau;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic JI()V
    .locals 1

    .line 1
    new-instance v0, Ldef/aau;

    invoke-direct {v0}, Ldef/aau;-><init>()V

    sput-object v0, Ldef/aau;->baA:Ldef/aau;

    return-void
.end method


# virtual methods
.method public a(Ldef/cfr;)V
    .locals 2
    .annotation runtime Ldef/cgc;
        value = "this(com.googlecode.mp4parser.AbstractBox) && ((execution(public * * (..)) && !( execution(* parseDetails()) || execution(* getNumOfBytesToFirstChild()) || execution(* getType()) || execution(* isParsed()) || execution(* getHeader(*)) || execution(* parse()) || execution(* getBox(*)) || execution(* getSize()) || execution(* getOffset()) || execution(* parseDetails()) || execution(* _parseDetails(*)) || execution(* parse(*,*,*,*)) || execution(* getIsoFile()) || execution(* getParent()) || execution(* setParent(*)) || execution(* getUserType()) || execution(* setUserType(*))) && !@annotation(com.googlecode.mp4parser.annotations.DoNotParseDetail)) || @annotation(com.googlecode.mp4parser.annotations.ParseDetail))"
    .end annotation

    .line 51
    invoke-interface {p1}, Ldef/cfr;->getTarget()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ldef/aal;

    if-eqz v0, :cond_1

    .line 52
    invoke-interface {p1}, Ldef/cfr;->getTarget()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/aal;

    invoke-virtual {v0}, Ldef/aal;->JB()Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    invoke-interface {p1}, Ldef/cfr;->getTarget()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/aal;

    invoke-virtual {p1}, Ldef/aal;->Jz()V

    :cond_0
    return-void

    .line 57
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Only methods in subclasses of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Ldef/aal;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " can  be annotated with ParseDetail"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
