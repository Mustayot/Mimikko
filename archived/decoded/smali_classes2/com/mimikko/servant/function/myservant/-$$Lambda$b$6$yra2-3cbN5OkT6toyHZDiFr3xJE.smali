.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/myservant/b$6;

.field private final synthetic f$1:Lcom/mimikko/common/bean/c;

.field private final synthetic f$2:Lcom/mimikko/servant/beans/VoicePackageInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/myservant/b$6;Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$0:Lcom/mimikko/servant/function/myservant/b$6;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$1:Lcom/mimikko/common/bean/c;

    iput-object p3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$2:Lcom/mimikko/servant/beans/VoicePackageInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$0:Lcom/mimikko/servant/function/myservant/b$6;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$1:Lcom/mimikko/common/bean/c;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE;->f$2:Lcom/mimikko/servant/beans/VoicePackageInfo;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/function/myservant/b$6;->lambda$yra2-3cbN5OkT6toyHZDiFr3xJE(Lcom/mimikko/servant/function/myservant/b$6;Lcom/mimikko/common/bean/c;Lcom/mimikko/servant/beans/VoicePackageInfo;Ljava/lang/Boolean;)V

    return-void
.end method
