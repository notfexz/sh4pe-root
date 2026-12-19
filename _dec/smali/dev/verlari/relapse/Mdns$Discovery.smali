.class final Ldev/verlari/relapse/Mdns$Discovery;
.super Ljava/lang/Object;
.source "Mdns.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/Mdns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Discovery"
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Ldev/verlari/relapse/Mdns;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/Mdns;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;)V"
        }
    .end annotation

    .line 219
    iput-object p1, p0, Ldev/verlari/relapse/Mdns$Discovery;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput-object p2, p0, Ldev/verlari/relapse/Mdns$Discovery;->map:Ljava/util/Map;

    .line 221
    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 0

    .line 225
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 0

    .line 242
    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 229
    iget-object v0, p0, Ldev/verlari/relapse/Mdns$Discovery;->this$0:Ldev/verlari/relapse/Mdns;

    iget-object v1, p0, Ldev/verlari/relapse/Mdns$Discovery;->map:Ljava/util/Map;

    invoke-static {v0, p1, v1}, Ldev/verlari/relapse/Mdns;->access$500(Ldev/verlari/relapse/Mdns;Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V

    .line 230
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 1

    .line 234
    if-eqz p1, :cond_0

    .line 235
    iget-object v0, p0, Ldev/verlari/relapse/Mdns$Discovery;->map:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$Discovery;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p1}, Ldev/verlari/relapse/Mdns;->access$200(Ldev/verlari/relapse/Mdns;)Ldev/verlari/relapse/Mdns$Listener;

    move-result-object p1

    invoke-interface {p1}, Ldev/verlari/relapse/Mdns$Listener;->onMdns()V

    .line 238
    :cond_0
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .line 247
    :try_start_0
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$Discovery;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p1}, Ldev/verlari/relapse/Mdns;->access$600(Ldev/verlari/relapse/Mdns;)Landroid/net/nsd/NsdManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    goto :goto_0

    .line 248
    :catchall_0
    move-exception p1

    .line 250
    :goto_0
    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .line 255
    :try_start_0
    iget-object p1, p0, Ldev/verlari/relapse/Mdns$Discovery;->this$0:Ldev/verlari/relapse/Mdns;

    invoke-static {p1}, Ldev/verlari/relapse/Mdns;->access$600(Ldev/verlari/relapse/Mdns;)Landroid/net/nsd/NsdManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 257
    goto :goto_0

    .line 256
    :catchall_0
    move-exception p1

    .line 258
    :goto_0
    return-void
.end method
