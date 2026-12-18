Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564580;
	b=DdEmwh1XO/RapsbF8+Pr66BjH8FA769B7WT7i1FS+S3cO2nzwO+em+zE/bzy5aJtGpXf
	 7hoISsjTOK2BVwbaal9pPD9Pt2VN5fEtHSIZEQ+Yz0y8KJSYybewvStWhYSxWrDN/XkZp
	 +dU1g8hfb6T9gwaVoWpHpOO7gWjLQ12O9VvSMHGnrtCrt5YaYfXKZ25UBIA0ODr1kNkpt
	 sWqqcCzPuzD+o6OkRraLM0oWTuyCPcRNR7GRQfkld6xLKFNwr9Y4DQeqGfdQ0l4DM1NWK
	 7O210Vl4osOTOE9L7v1PM7mphgdNIT7xD0nOrG8TVc/zTpm1qCbBhb9bhNIFb7xe4uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zIw4iSuSXADa5i7Wlx+mvWOBKQqwJqddzziKUdDPSA0=;
	b=mPEk3iTadces+lTMYxPXo8XTjUFwCQZqYMrWFFnjx5HFm9cww6B4XehiY7fLGyNrqiCF
	 z6Ba+HEOjEpnuNupn8we+B+O8yiDqslPhR8TpCZIg7VP4x/Stu6p+am23OG1Bd5FvM/w1
	 FSfVpOdppZFg3ycuiYKQXs51OpZymSImUvVdeMJIQu2zEDRr4YP2Fj/xSFdDg/Y1IIaN1
	 bzACap93O0WdN05varhvKK6NX/iFTwdVmBISO/QVNDgZ3kckSIHJKpWKOhdhtwFMyJ621
	 JnV7xV2rKII6f9RLMjB5Jwu3udnUKBIJH7kVXIpN81cUwYaXqBap7LYlhcYAI8+vwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gTRlfh5E;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5360A606A32C;
	Fri, 18 Dec 2026 03:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5360A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gTRlfh5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zI
	w4iSuSXADa5i7Wlx+mvWOBKQqwJqddzziKUdDPSA0=; b=gTRlfh5El4BLg4/+gr
	N2XXDh6iYen87enJ7XRja+DM6o9RUHp0USuQp/zwJZqbPGkcJZDjeZqXCRHj5xnX
	b52IvhwY/S+0SlGeiDaMxDURpp3p+Ax5wGibzkEWlkcmYjG/OMwBHrOY1AuW+Z6H
	PCBUC7DlWsz79IQgnIBxw7pMc=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCX13CXqCRr6IG8LA--.31398S3;
	Fri, 18 Dec 2026 11:29:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH rdma-rc 1/1] RDMA/rxe: fix per-netns UDP socket lifetime races
Date: Fri, 18 Dec 2026 11:29:27 +0800
Message-ID: <20261218032927.18-2-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218032927.18-1-shxzhaosr@163.com>
References: <20261218032927.18-1-shxzhaosr@163.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgCX13CXqCRr6IG8LA--.31398S3
X-Coremail-Antispam: 1Uf129KBjvAXoWfGr4rtr43GF1DKF1rKFykXwb_yoW8WrWUZo
	WxGF1fJ3W8Ary8XayxXF1rGa4jvwn8WwsxJrsxKws09ayktay8Cry3A3W5WFWagF4rGF4k
	XryUGw4UKF4xWFyfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTR92-nUUUUU
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hk0cmskqJm-GwAA3r

The per-netns RoCEv2 UDP sockets were shared between rxe devices by using
sk->sk_refcnt as a device counter: rxe_net_ipv{4,6}_init() looked the
socket up under rcu_read_lock(), dropped the lock and then did an
unconditional sock_hold(), while rxe_sock_put() decided between
__sock_put() and releasing the socket from a racy refcount_read().

A concurrent "rdma link add" and "rdma link delete" in one namespace can
therefore take a reference on a socket that is being (or has been)
released, which KASAN reports as a slab-use-after-free in rxe_net_init(),
or, more often, silently leaks an unhashed socket and leaves the new
device without a receive socket.  Transient sk_refcnt holders (sock_diag,
BPF iterators) and dellink racing NETDEV_UNREGISTER for the same device
also unbalance the count.

Track the users of the sockets explicitly: each rxe device is attached
to its namespace under a mutex, the sockets are created by the first
attach and released by the last detach, and detach is idempotent and
also called from rxe_dealloc().  rxe_ns_exit() detaches leftovers so a
late detach never touches a freed namespace.  rxe_find_route6() now
uses the IPv6 socket only within an RCU read-side section.

Fixes: 13f2a53c2a71 ("RDMA/rxe: Add net namespace support for IPv4/IPv6 sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/infiniband/sw/rxe/rxe.c       |   7 +-
 drivers/infiniband/sw/rxe/rxe_net.c   | 146 ++++-----------------
 drivers/infiniband/sw/rxe/rxe_net.h   |   2 +-
 drivers/infiniband/sw/rxe/rxe_ns.c    | 174 +++++++++++++++++++-------
 drivers/infiniband/sw/rxe/rxe_ns.h    |  15 +--
 drivers/infiniband/sw/rxe/rxe_verbs.h |   4 +
 6 files changed, 162 insertions(+), 186 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe.c b/drivers/infiniband/sw/rxe/rxe.c
index af39209..c9ef0d2 100644
--- a/drivers/infiniband/sw/rxe/rxe.c
+++ b/drivers/infiniband/sw/rxe/rxe.c
@@ -22,6 +22,9 @@ void rxe_dealloc(struct ib_device *ib_dev)
 {
 	struct rxe_dev *rxe = container_of(ib_dev, struct rxe_dev, ib_dev);
 
+	/* safety net for paths that never called dellink (e.g. rmmod) */
+	rxe_ns_detach(rxe);
+
 	rxe_pool_cleanup(&rxe->uc_pool);
 	rxe_pool_cleanup(&rxe->pd_pool);
 	rxe_pool_cleanup(&rxe->ah_pool);
@@ -236,10 +239,6 @@ static int rxe_newlink(const char *ibdev_name, struct net_device *ndev)
 		goto err;
 	}
 
-	err = rxe_net_init(ndev);
-	if (err)
-		return err;
-
 	err = rxe_net_add(ibdev_name, ndev);
 	if (err) {
 		rxe_err("failed to add %s\n", ndev->name);
diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
index c572cda..20a3207 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -19,10 +19,6 @@
 #include "rxe_loc.h"
 #include "rxe_ns.h"
 
-#ifndef SK_REF_FOR_TUNNEL
-#define SK_REF_FOR_TUNNEL	2
-#endif
-
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 /*
  * lockdep can detect false positive circular dependencies
@@ -141,7 +137,10 @@ static struct dst_entry *rxe_find_route6(struct rxe_qp *qp,
 	memcpy(&fl6.daddr, daddr, sizeof(*daddr));
 	fl6.flowi6_proto = IPPROTO_UDP;
 
-	ndst = ip6_dst_lookup_flow(net, rxe_ns_pernet_sk6(net), &fl6, NULL);
+	/* the per-net socket is only valid inside the rcu read section */
+	rcu_read_lock();
+	ndst = ip6_dst_lookup_flow(net, rxe_ns_pernet_sk6_rcu(net), &fl6, NULL);
+	rcu_read_unlock();
 	if (IS_ERR(ndst)) {
 		rxe_dbg_qp(qp, "no route to %pI6\n", daddr);
 		return NULL;
@@ -256,8 +255,7 @@ drop:
 	return 0;
 }
 
-static struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port,
-					   bool ipv6)
+struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool ipv6)
 {
 	int err;
 	struct socket *sock;
@@ -288,12 +286,6 @@ static struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port,
 	return sock;
 }
 
-static void rxe_release_udp_tunnel(struct sock *sk)
-{
-	if (sk)
-		udp_tunnel_sock_release(sk);
-}
-
 static void prepare_udp_hdr(struct sk_buff *skb, __be16 src_port,
 			    __be16 dst_port)
 {
@@ -654,50 +646,33 @@ int rxe_net_add(const char *ibdev_name, struct net_device *ndev)
 	if (!rxe)
 		return -ENOMEM;
 
+	INIT_LIST_HEAD(&rxe->ns_node);
+	err = rxe_ns_attach(rxe, dev_net(ndev));
+	if (err)
+		goto err_dealloc;
+
 	ib_mark_name_assigned_by_user(&rxe->ib_dev);
 
 	err = rxe_add(rxe, ndev->mtu, ibdev_name, ndev);
-	if (err) {
-		ib_dealloc_device(&rxe->ib_dev);
-		return err;
-	}
+	if (err)
+		goto err_detach;
 
 	return 0;
-}
 
-static void rxe_sock_put(struct sock *sk,
-					void (*set_sk)(struct net *, struct sock *),
-					struct net *net)
-{
-	if (refcount_read(&sk->sk_refcnt) > SK_REF_FOR_TUNNEL) {
-		__sock_put(sk);
-	} else {
-		set_sk(net, NULL);
-		rxe_release_udp_tunnel(sk);
-	}
+err_detach:
+	rxe_ns_detach(rxe);
+err_dealloc:
+	ib_dealloc_device(&rxe->ib_dev);
+	return err;
 }
 
+/*
+ * Called from dellink, NETDEV_UNREGISTER and rxe_dealloc, possibly concurrently
+ * for the same device; rxe_ns_detach() makes this exactly-once.
+ */
 void rxe_net_del(struct ib_device *dev)
 {
-	struct net_device *ndev;
-	struct sock *sk;
-	struct net *net;
-
-	ndev = ib_device_get_netdev(dev, 1);
-	if (!ndev)
-		return;
-
-	net = dev_net(ndev);
-
-	sk = rxe_ns_pernet_sk4(net);
-	if (sk)
-		rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
-
-	sk = rxe_ns_pernet_sk6(net);
-	if (sk)
-		rxe_sock_put(sk, rxe_ns_pernet_set_sk6, net);
-
-	dev_put(ndev);
+	rxe_ns_detach(container_of(dev, struct rxe_dev, ib_dev));
 }
 
 static void rxe_port_event(struct rxe_dev *rxe,
@@ -812,56 +787,6 @@ static struct notifier_block rxe_net_notifier = {
 	.notifier_call = rxe_notify,
 };
 
-static int rxe_net_ipv4_init(struct net *net)
-{
-	struct sock *sk;
-	struct socket *sock;
-
-	sk = rxe_ns_pernet_sk4(net);
-	if (sk) {
-		sock_hold(sk);
-		return 0;
-	}
-
-	sock = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), false);
-	if (IS_ERR(sock)) {
-		pr_err("Failed to create IPv4 UDP tunnel\n");
-		return -1;
-	}
-	rxe_ns_pernet_set_sk4(net, sock->sk);
-
-	return 0;
-}
-
-static int rxe_net_ipv6_init(struct net *net)
-{
-#if IS_ENABLED(CONFIG_IPV6)
-	struct sock *sk;
-	struct socket *sock;
-
-	sk = rxe_ns_pernet_sk6(net);
-	if (sk) {
-		sock_hold(sk);
-		return 0;
-	}
-
-	sock = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), true);
-	if (PTR_ERR(sock) == -EAFNOSUPPORT) {
-		pr_warn("IPv6 is not supported, can not create a UDPv6 socket\n");
-		return 0;
-	}
-
-	if (IS_ERR(sock)) {
-		pr_err("Failed to create IPv6 UDP tunnel\n");
-		return -1;
-	}
-
-	rxe_ns_pernet_set_sk6(net, sock->sk);
-
-#endif
-	return 0;
-}
-
 int rxe_register_notifier(void)
 {
 	int err;
@@ -879,30 +804,3 @@ void rxe_net_exit(void)
 {
 	unregister_netdevice_notifier(&rxe_net_notifier);
 }
-
-int rxe_net_init(struct net_device *ndev)
-{
-	struct net *net;
-	struct sock *sk;
-	int err;
-
-	net = dev_net(ndev);
-
-	err = rxe_net_ipv4_init(net);
-	if (err)
-		return err;
-
-	err = rxe_net_ipv6_init(net);
-	if (err)
-		goto err_out;
-
-	return 0;
-
-err_out:
-	/* If ipv6 error, release ipv4 resource */
-	sk = rxe_ns_pernet_sk4(net);
-	if (sk)
-		rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
-
-	return err;
-}
diff --git a/drivers/infiniband/sw/rxe/rxe_net.h b/drivers/infiniband/sw/rxe/rxe_net.h
index 5624967..3d1c5c8 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.h
+++ b/drivers/infiniband/sw/rxe/rxe_net.h
@@ -15,7 +15,7 @@ int rxe_net_add(const char *ibdev_name, struct net_device *ndev);
 void rxe_net_del(struct ib_device *dev);
 
 int rxe_register_notifier(void);
-int rxe_net_init(struct net_device *ndev);
+struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool ipv6);
 void rxe_net_exit(void);
 
 #endif /* RXE_NET_H */
diff --git a/drivers/infiniband/sw/rxe/rxe_ns.c b/drivers/infiniband/sw/rxe/rxe_ns.c
index 64621c8..f5122b6 100644
--- a/drivers/infiniband/sw/rxe/rxe_ns.c
+++ b/drivers/infiniband/sw/rxe/rxe_ns.c
@@ -4,25 +4,42 @@
 #include <net/netns/generic.h>
 #include <net/net_namespace.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/skbuff.h>
 #include <linux/pid_namespace.h>
 #include <net/udp_tunnel.h>
 
+#include "rxe.h"
 #include "rxe_ns.h"
 
 /*
- * Per network namespace data
+ * Per network namespace data.
+ *
+ * The UDP tunnel sockets are shared by all rxe devices attached to the
+ * namespace.  Their lifetime is tied to @devs (the set of attached rxe
+ * devices), not to sk->sk_refcnt: the sockets exist iff @devs is not
+ * empty.  @devs and the publication of rxe_sk4/rxe_sk6 are protected by
+ * rxe_ns_mutex.  Lockless readers must use rcu_read_lock() and must not
+ * use the socket after rcu_read_unlock() (UDP sockets are SOCK_RCU_FREE).
  */
 struct rxe_ns_sock {
 	struct sock __rcu *rxe_sk4;
 	struct sock __rcu *rxe_sk6;
+	struct list_head devs;
 };
 
+static DEFINE_MUTEX(rxe_ns_mutex);
+
 /*
  * Index to store custom data for each network namespace.
  */
 static unsigned int rxe_pernet_id;
 
+static struct rxe_ns_sock *rxe_ns_sk(struct net *net)
+{
+	return net_generic(net, rxe_pernet_id);
+}
+
 /*
  * Called for every existing and added network namespaces
  */
@@ -31,34 +48,52 @@ static int rxe_ns_init(struct net *net)
 	/* defer socket create in the namespace to the first
 	 * device create.
 	 */
+	INIT_LIST_HEAD(&rxe_ns_sk(net)->devs);
 
 	return 0;
 }
 
+/* Unpublish and release both sockets. Caller holds rxe_ns_mutex. */
+static void rxe_ns_release_socks(struct rxe_ns_sock *ns_sk)
+{
+	struct sock *sk4, *sk6;
+
+	lockdep_assert_held(&rxe_ns_mutex);
+
+	sk4 = rcu_replace_pointer(ns_sk->rxe_sk4, NULL,
+				  lockdep_is_held(&rxe_ns_mutex));
+	sk6 = rcu_replace_pointer(ns_sk->rxe_sk6, NULL,
+				  lockdep_is_held(&rxe_ns_mutex));
+	if (!sk4 && !sk6)
+		return;
+
+	/* wait for rcu readers, e.g. rxe_find_route6() */
+	synchronize_rcu();
+
+	if (sk4)
+		udp_tunnel_sock_release(sk4);
+	if (sk6)
+		udp_tunnel_sock_release(sk6);
+}
+
 static void rxe_ns_exit(struct net *net)
 {
-	/* called when the network namespace is removed
+	/* called when the network namespace is removed, or for every
+	 * namespace on module unload.  Devices that are still attached
+	 * (e.g. their unregistration is queued, or ib_unregister_driver()
+	 * did not go through dellink) are detached here, so that a later
+	 * rxe_ns_detach() never dereferences the freed net.
 	 */
-	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
-	struct sock *sk;
-
-	rcu_read_lock();
-	sk = rcu_dereference(ns_sk->rxe_sk4);
-	rcu_read_unlock();
-	if (sk) {
-		rcu_assign_pointer(ns_sk->rxe_sk4, NULL);
-		udp_tunnel_sock_release(sk);
-	}
+	struct rxe_ns_sock *ns_sk = rxe_ns_sk(net);
+	struct rxe_dev *rxe, *tmp;
 
-#if IS_ENABLED(CONFIG_IPV6)
-	rcu_read_lock();
-	sk = rcu_dereference(ns_sk->rxe_sk6);
-	rcu_read_unlock();
-	if (sk) {
-		rcu_assign_pointer(ns_sk->rxe_sk6, NULL);
-		udp_tunnel_sock_release(sk);
+	mutex_lock(&rxe_ns_mutex);
+	list_for_each_entry_safe(rxe, tmp, &ns_sk->devs, ns_node) {
+		list_del_init(&rxe->ns_node);
+		rxe->ns_net = NULL;
 	}
-#endif
+	rxe_ns_release_socks(ns_sk);
+	mutex_unlock(&rxe_ns_mutex);
 }
 
 /*
@@ -71,45 +106,88 @@ static struct pernet_operations rxe_net_ops = {
 	.size = sizeof(struct rxe_ns_sock),
 };
 
-struct sock *rxe_ns_pernet_sk4(struct net *net)
+/*
+ * Attach @rxe to @net, creating the namespace sockets for the first
+ * device.  Each successful call must be paired with rxe_ns_detach();
+ * extra rxe_ns_detach() calls are harmless.
+ */
+int rxe_ns_attach(struct rxe_dev *rxe, struct net *net)
 {
-	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
-	struct sock *sk;
+	struct rxe_ns_sock *ns_sk = rxe_ns_sk(net);
+	struct socket *sock4, *sock6 = NULL;
+	int err = 0;
+
+	mutex_lock(&rxe_ns_mutex);
+	if (WARN_ON_ONCE(rxe->ns_net)) {
+		err = -EINVAL;
+		goto out;
+	}
 
-	rcu_read_lock();
-	sk = rcu_dereference(ns_sk->rxe_sk4);
-	rcu_read_unlock();
+	if (!list_empty(&ns_sk->devs))
+		goto attach;
 
-	return sk;
-}
+	sock4 = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), false);
+	if (IS_ERR(sock4)) {
+		err = PTR_ERR(sock4);
+		pr_err("Failed to create IPv4 UDP tunnel: %d\n", err);
+		goto out;
+	}
 
-void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk)
-{
-	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
+	if (IS_ENABLED(CONFIG_IPV6)) {
+		sock6 = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT),
+					     true);
+		if (IS_ERR(sock6)) {
+			err = PTR_ERR(sock6);
+			sock6 = NULL;
+			if (err != -EAFNOSUPPORT) {
+				pr_err("Failed to create IPv6 UDP tunnel: %d\n",
+				       err);
+				udp_tunnel_sock_release(sock4->sk);
+				goto out;
+			}
+			pr_warn("IPv6 is not supported, can not create a UDPv6 socket\n");
+			err = 0;
+		}
+	}
 
-	rcu_assign_pointer(ns_sk->rxe_sk4, sk);
-	synchronize_rcu();
+	rcu_assign_pointer(ns_sk->rxe_sk4, sock4->sk);
+	if (sock6)
+		rcu_assign_pointer(ns_sk->rxe_sk6, sock6->sk);
+
+attach:
+	list_add_tail(&rxe->ns_node, &ns_sk->devs);
+	rxe->ns_net = net;
+out:
+	mutex_unlock(&rxe_ns_mutex);
+	return err;
 }
 
-#if IS_ENABLED(CONFIG_IPV6)
-struct sock *rxe_ns_pernet_sk6(struct net *net)
+/* Drop @rxe's use of its namespace sockets.  Idempotent. */
+void rxe_ns_detach(struct rxe_dev *rxe)
 {
-	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
-	struct sock *sk;
-
-	rcu_read_lock();
-	sk = rcu_dereference(ns_sk->rxe_sk6);
-	rcu_read_unlock();
-
-	return sk;
+	struct rxe_ns_sock *ns_sk;
+
+	mutex_lock(&rxe_ns_mutex);
+	if (!rxe->ns_net)
+		goto out;
+
+	ns_sk = rxe_ns_sk(rxe->ns_net);
+	list_del_init(&rxe->ns_node);
+	rxe->ns_net = NULL;
+	if (list_empty(&ns_sk->devs))
+		rxe_ns_release_socks(ns_sk);
+out:
+	mutex_unlock(&rxe_ns_mutex);
 }
 
-void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk)
+#if IS_ENABLED(CONFIG_IPV6)
+/*
+ * Caller must hold rcu_read_lock(); the returned socket (may be NULL)
+ * must not be used after rcu_read_unlock() and no reference is taken.
+ */
+struct sock *rxe_ns_pernet_sk6_rcu(struct net *net)
 {
-	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
-
-	rcu_assign_pointer(ns_sk->rxe_sk6, sk);
-	synchronize_rcu();
+	return rcu_dereference(rxe_ns_sk(net)->rxe_sk6);
 }
 #endif /* IPV6 */
 
diff --git a/drivers/infiniband/sw/rxe/rxe_ns.h b/drivers/infiniband/sw/rxe/rxe_ns.h
index 4da2709..09412b2 100644
--- a/drivers/infiniband/sw/rxe/rxe_ns.h
+++ b/drivers/infiniband/sw/rxe/rxe_ns.h
@@ -3,21 +3,18 @@
 #ifndef RXE_NS_H
 #define RXE_NS_H
 
-struct sock *rxe_ns_pernet_sk4(struct net *net);
-void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk);
+struct rxe_dev;
+
+int rxe_ns_attach(struct rxe_dev *rxe, struct net *net);
+void rxe_ns_detach(struct rxe_dev *rxe);
 
 #if IS_ENABLED(CONFIG_IPV6)
-void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk);
-struct sock *rxe_ns_pernet_sk6(struct net *net);
+struct sock *rxe_ns_pernet_sk6_rcu(struct net *net);
 #else /* IPv6 */
-static inline struct sock *rxe_ns_pernet_sk6(struct net *net)
+static inline struct sock *rxe_ns_pernet_sk6_rcu(struct net *net)
 {
 	return NULL;
 }
-
-static inline void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk)
-{
-}
 #endif /* IPv6 */
 
 int rxe_namespace_init(void);
diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/sw/rxe/rxe_verbs.h
index 80df376..044385d 100644
--- a/drivers/infiniband/sw/rxe/rxe_verbs.h
+++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
@@ -449,6 +449,10 @@ struct rxe_dev {
 	atomic64_t		stats_counters[RXE_NUM_OF_COUNTERS];
 
 	struct rxe_port		port;
+
+	/* per-netns UDP socket membership, protected by rxe_ns_mutex */
+	struct net		*ns_net;
+	struct list_head	ns_node;
 };
 
 static inline void rxe_counter_inc(struct rxe_dev *rxe, enum rxe_counters index)
-- 
2.53.0

