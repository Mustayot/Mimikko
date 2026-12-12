.class Lcom/mimikko/mimikkoui/analytics/bugly/a$2;
.super Lcom/tencent/bugly/crashreport/CrashReport$CrashHandleCallback;
.source "BuglyUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/analytics/bugly/a;->d(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$2;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-direct {p0}, Lcom/tencent/bugly/crashreport/CrashReport$CrashHandleCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCrashHandleStart(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 209
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$2;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$2;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bfr;

    move-object v1, v6

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 212
    invoke-interface/range {v0 .. v5}, Ldef/bfr;->a(Ljava/util/Map;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-object v6
.end method

.method public onCrashHandleStart2GetExtraDatas(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 0

    :try_start_0
    const-string p1, "Extra data."

    const-string p2, "UTF-8"

    .line 222
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method
