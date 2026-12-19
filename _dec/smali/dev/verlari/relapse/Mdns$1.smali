.class Ldev/verlari/relapse/Mdns$1;
.super Ljava/lang/Object;
.source "Mdns.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/verlari/relapse/Mdns;->resolveNext()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/verlari/relapse/Mdns;

.field final synthetic val$req:Ldev/verlari/relapse/Mdns$Req;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/Mdns;Ldev/verlari/relapse/Mdns$Req;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    iput-object p2, p0, Ldev/verlari/relapse/Mdns$1;->val$req:Ldev/verlari/relapse/Mdns$Req;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private finish()V
    .locals 3

    .line 202
    iget-object v0, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns;->access$000(Ldev/verlari/relapse/Mdns;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    .line 203
    :try_start_0
    iget-object v1, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/verlari/relapse/Mdns;->access$302(Ldev/verlari/relapse/Mdns;Z)Z

    .line 204
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    iget-object v0, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns;->access$100(Ldev/verlari/relapse/Mdns;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    new-instance v2, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda0;-><init>(Ldev/verlari/relapse/Mdns;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 206
    return-void

    .line 204
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static synthetic lambda$finish$1(Ldev/verlari/relapse/Mdns;)V
    .locals 0

    .line 205
    invoke-static {p0}, Ldev/verlari/relapse/Mdns;->access$400(Ldev/verlari/relapse/Mdns;)V

    return-void
.end method

.method static synthetic lambda$onResolveFailed$0(Ldev/verlari/relapse/Mdns;)V
    .locals 0

    .line 186
    invoke-static {p0}, Ldev/verlari/relapse/Mdns;->access$400(Ldev/verlari/relapse/Mdns;)V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 3

    .line 181
    invoke-direct {p0}, Ldev/verlari/relapse/Mdns$1;->finish()V

    .line 182
    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    if-eqz p1, :cond_0

    .line 183
    iget-object p2, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p2}, Ldev/verlari/relapse/Mdns;->access$000(Ldev/verlari/relapse/Mdns;)Ljava/util/List;

    move-result-object p2

    monitor-enter p2

    .line 184
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns;->access$000(Ldev/verlari/relapse/Mdns;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ldev/verlari/relapse/Mdns$Req;

    iget-object v2, p0, Ldev/verlari/relapse/Mdns$1;->val$req:Ldev/verlari/relapse/Mdns$Req;

    iget-object v2, v2, Ldev/verlari/relapse/Mdns$Req;->map:Ljava/util/Map;

    invoke-direct {v1, p1, v2}, Ldev/verlari/relapse/Mdns$Req;-><init>(Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p1}, Ldev/verlari/relapse/Mdns;->access$100(Ldev/verlari/relapse/Mdns;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    new-instance v0, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda1;-><init>(Ldev/verlari/relapse/Mdns;)V

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 185
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 188
    :cond_0
    :goto_0
    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 3

    .line 192
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v0

    if-lez v0, :cond_1

    .line 193
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "localhost"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 194
    :goto_0
    new-instance v1, Ldev/verlari/relapse/Mdns$Svc;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p1

    invoke-direct {v1, v2, v0, p1}, Ldev/verlari/relapse/Mdns$Svc;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 195
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$1;->val$req:Ldev/verlari/relapse/Mdns$Req;

    iget-object p1, p1, Ldev/verlari/relapse/Mdns$Req;->map:Ljava/util/Map;

    iget-object v0, v1, Ldev/verlari/relapse/Mdns$Svc;->name:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$1;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p1}, Ldev/verlari/relapse/Mdns;->access$200(Ldev/verlari/relapse/Mdns;)Ldev/verlari/relapse/Mdns$Listener;

    move-result-object p1

    invoke-interface {p1}, Ldev/verlari/relapse/Mdns$Listener;->onMdns()V

    .line 198
    :cond_1
    invoke-direct {p0}, Ldev/verlari/relapse/Mdns$1;->finish()V

    .line 199
    return-void
.end method
