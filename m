Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693657;
	b=wvRBNqn/TMqrL4hka4aJDTc8cEutT4SrZ+9KGiRcMyBuAIBgqnd5Fc2QRIYAGNpXke8Y
	 ZtSR3GTKofz5CWGnQGJ7K1PHQbpKiAjQVzwvrW/3KAGWHkzAfv7HZrxec1QW04d27aYb+
	 phClDaSdPwdAgGaI61r925cO7D7QbfL49Ced6V0Qiwa3P6Akmck/AmAA+64T7v+spSo7w
	 1sd5kP9ZV4CEHLm+HdrllH2wwFT3rJp/R/IiSxxhFXYjkskxFkRIVGGLz4d9LGZtDwqJ9
	 6drl83mp6JPBawP3J2KnWxJhBncYClJBBPSAdYlwADRsulchQ9nLxzZv3hgN4SzKlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693657;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yWaapvjhu6zIXf9fzF4bvUv+w5hrKKKmW/XBRxSoKho=;
	b=e5DqNJXP1cwhxydBk33uA/WdDJ/qbyZh7Pza7UWUL0Usnwoemm0An7rFFDLOxw55q5Tx
	 VlvPuAhe23o79E1aQYsi7tH7da728Qd6Zg8hNZOvz8npL5LGuCu/RdSNziYFXwstYawFG
	 eHveShjKoR2FIFMwQ7/8yB3crJrJj7GHypgu8jhQB4o6mndR5wJApEgZdjpx5tSKv5xIr
	 9MthSVkO1qzg/6pjs/6cHXUtxO/8E1+oFjTTIsWhSWxW/ogTM6nmC+/44KSj42iN+RWxD
	 NfyX7gBc+/SjJ+0b6y/qSs4h8IhYr/ThqfOnGZVTWFSR27yXrkdHMJ8oBnNSDRHDADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=AQDAlu+s;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4250C606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 05:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4250C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=AQDAlu+s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693652; x=1798952852;
	bh=yWaapvjhu6zIXf9fzF4bvUv+w5hrKKKmW/XBRxSoKho=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AQDAlu+sqioNuGX1EdzdVUhTU9V4M2kPzc3oq6p7hR3VIGUg2uaVWQvpSCsa0mrIK
	 8/BbBlH8TaK0xTr1ymo6z2FjAj/iqkoE0kat3OQldCSthlQhSRf5h45ztOVSPWwpWX
	 InnocWLb8nTCdfJk7XBowfTFdI1RnzDomtCpVAS2JQwDLqBpSWKNiSKBz5Ovrb0Z6l
	 hcoDe/RVB0h7ZjosIgIvRMI8rYmV1elIhJML400do1DprOdlGd0XtXKUEZ/xr0R3Zy
	 /f19KtD93nGs4Z48Esh+R7gFopyukOnlnAKyXHAy2rc4MEfFQNlETjqEM08WLyl6eo
	 bQ37kKgNmzx5Q==
Date: Thu, 31 Dec 2026 05:07:25 +0000
To: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Allison Henderson <achender@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] rds: isolate congestion maps by network namespace
Message-ID: <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
In-Reply-To: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 39665b4c3fd8cd5b5e280e92792ac4bfcf395112
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

RDS congestion maps are stored in a global tree keyed only by address.
RDS-TCP connections in different network namespaces can therefore share
the same map. A full receive queue at an address in one namespace can
set a congestion bit that makes an unrelated send in another namespace
fail with -ENOBUFS. Closing a socket can similarly clear another
namespace's congestion state.

Give each namespace its own congestion-map tree. Use the connection's
namespace when acquiring maps and the socket's namespace when clearing
a closed port. Limit congestion-monitor notifications to sockets in
the map's namespace as well.

Release the namespace's map references from its pernet exit callback.
Each connection holds references to its local and remote maps until
its final free, including connections whose final release follows the
transport's netns exit callback. Drop those references on every
connection creation failure and duplicate-connection path. Socket close
takes a temporary map reference before leaving the tree lock.

This allows namespace teardown to reclaim its maps without freeing
pages still used by a connection or its congestion-update messages.
Reject new map acquisitions once the namespace's map teardown starts.

This issue was found with static analysis.

Fixes: d5a8ac28a7ff ("RDS-TCP: Make RDS-TCP work correctly when it is set u=
p in a netns other than init_net")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 net/rds/af_rds.c     |   9 ++-
 net/rds/cong.c       | 162 ++++++++++++++++++++++++++++++++-----------
 net/rds/connection.c |  14 ++--
 net/rds/rds.h        |   4 ++
 4 files changed, 140 insertions(+), 49 deletions(-)

diff --git a/net/rds/af_rds.c b/net/rds/af_rds.c
index 021ce68..f0884c2 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -986,10 +986,14 @@ static int __init rds_init(void)
 =09if (ret)
 =09=09goto out;
=20
-=09ret =3D rds_conn_init();
+=09ret =3D rds_cong_init();
 =09if (ret)
 =09=09goto out_bind;
=20
+=09ret =3D rds_conn_init();
+=09if (ret)
+=09=09goto out_cong;
+
 =09ret =3D rds_threads_init();
 =09if (ret)
 =09=09goto out_conn;
@@ -1026,8 +1030,9 @@ out_threads:
 =09rds_threads_exit();
 out_conn:
 =09rds_conn_exit();
-=09rds_cong_exit();
 =09rds_page_exit();
+out_cong:
+=09rds_cong_exit();
 out_bind:
 =09rds_bind_lock_destroy();
 out:
diff --git a/net/rds/cong.c b/net/rds/cong.c
index f7634ce..ae3f0ff 100644
--- a/net/rds/cong.c
+++ b/net/rds/cong.c
@@ -35,6 +35,7 @@
 #include <linux/rbtree.h>
 #include <linux/bitops.h>
 #include <linux/export.h>
+#include <net/netns/generic.h>
=20
 #include "rds.h"
=20
@@ -99,12 +100,31 @@ static DEFINE_RWLOCK(rds_cong_monitor_lock);
  *  lock masks interrupts.
  */
 static DEFINE_SPINLOCK(rds_cong_lock);
-static struct rb_root rds_cong_tree =3D RB_ROOT;
+struct rds_cong_net {
+=09struct rb_root tree;
+=09bool exiting;
+};
=20
-static struct rds_cong_map *rds_cong_tree_walk(const struct in6_addr *addr=
,
+static unsigned int rds_cong_net_id;
+
+static void rds_cong_put_map(struct rds_cong_map *map)
+{
+=09unsigned long i;
+
+=09if (!map || !refcount_dec_and_test(&map->m_refcount))
+=09=09return;
+
+=09for (i =3D 0; i < RDS_CONG_MAP_PAGES && map->m_page_addrs[i]; i++)
+=09=09free_page(map->m_page_addrs[i]);
+=09kfree(map);
+}
+
+static struct rds_cong_map *rds_cong_tree_walk(struct net *net,
+=09=09=09=09=09       const struct in6_addr *addr,
 =09=09=09=09=09       struct rds_cong_map *insert)
 {
-=09struct rb_node **p =3D &rds_cong_tree.rb_node;
+=09struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
+=09struct rb_node **p =3D &rn->tree.rb_node;
 =09struct rb_node *parent =3D NULL;
 =09struct rds_cong_map *map;
=20
@@ -125,57 +145,57 @@ static struct rds_cong_map *rds_cong_tree_walk(const =
struct in6_addr *addr,
=20
 =09if (insert) {
 =09=09rb_link_node(&insert->m_rb_node, parent, p);
-=09=09rb_insert_color(&insert->m_rb_node, &rds_cong_tree);
+=09=09rb_insert_color(&insert->m_rb_node, &rn->tree);
 =09}
 =09return NULL;
 }
=20
 /*
- * There is only ever one bitmap for any address.  Connections try and all=
ocate
- * these bitmaps in the process getting pointers to them.  The bitmaps are=
 only
- * ever freed as the module is removed after all connections have been fre=
ed.
+ * The namespace tree owns one reference to each map until netns teardown.
+ * Connections hold their own references until their final free, which can
+ * happen after the transport's netns exit callback has returned.
  */
-static struct rds_cong_map *rds_cong_from_addr(const struct in6_addr *addr=
)
+static struct rds_cong_map *rds_cong_from_addr(struct net *net,
+=09=09=09=09=09       const struct in6_addr *addr)
 {
+=09struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
+=09struct rds_cong_map *ret =3D ERR_PTR(-ENOMEM);
 =09struct rds_cong_map *map;
-=09struct rds_cong_map *ret =3D NULL;
-=09unsigned long zp;
-=09unsigned long i;
 =09unsigned long flags;
+=09unsigned long i;
=20
 =09map =3D kzalloc_obj(struct rds_cong_map);
 =09if (!map)
-=09=09return NULL;
+=09=09return ERR_PTR(-ENOMEM);
=20
 =09map->m_addr =3D *addr;
+=09map->m_net_cookie =3D net->net_cookie;
+=09refcount_set(&map->m_refcount, 1);
 =09init_waitqueue_head(&map->m_waitq);
 =09INIT_LIST_HEAD(&map->m_conn_list);
=20
 =09for (i =3D 0; i < RDS_CONG_MAP_PAGES; i++) {
-=09=09zp =3D get_zeroed_page(GFP_KERNEL);
-=09=09if (zp =3D=3D 0)
+=09=09map->m_page_addrs[i] =3D get_zeroed_page(GFP_KERNEL);
+=09=09if (!map->m_page_addrs[i])
 =09=09=09goto out;
-=09=09map->m_page_addrs[i] =3D zp;
 =09}
=20
 =09spin_lock_irqsave(&rds_cong_lock, flags);
-=09ret =3D rds_cong_tree_walk(addr, map);
-=09spin_unlock_irqrestore(&rds_cong_lock, flags);
-
-=09if (!ret) {
-=09=09ret =3D map;
-=09=09map =3D NULL;
+=09if (rn->exiting) {
+=09=09ret =3D ERR_PTR(-ENETDOWN);
+=09} else {
+=09=09ret =3D rds_cong_tree_walk(net, addr, map);
+=09=09if (!ret) {
+=09=09=09ret =3D map;
+=09=09=09map =3D NULL;
+=09=09}
+=09=09refcount_inc(&ret->m_refcount);
 =09}
+=09spin_unlock_irqrestore(&rds_cong_lock, flags);
=20
 out:
-=09if (map) {
-=09=09for (i =3D 0; i < RDS_CONG_MAP_PAGES && map->m_page_addrs[i]; i++)
-=09=09=09free_page(map->m_page_addrs[i]);
-=09=09kfree(map);
-=09}
-
+=09rds_cong_put_map(map);
 =09rdsdebug("map %p for addr %pI6c\n", ret, addr);
-
 =09return ret;
 }
=20
@@ -203,13 +223,32 @@ void rds_cong_remove_conn(struct rds_connection *conn=
)
 =09spin_unlock_irqrestore(&rds_cong_lock, flags);
 }
=20
+void rds_cong_put_maps(struct rds_connection *conn)
+{
+=09rds_cong_put_map(conn->c_lcong);
+=09rds_cong_put_map(conn->c_fcong);
+=09conn->c_lcong =3D NULL;
+=09conn->c_fcong =3D NULL;
+}
+
 int rds_cong_get_maps(struct rds_connection *conn)
 {
-=09conn->c_lcong =3D rds_cong_from_addr(&conn->c_laddr);
-=09conn->c_fcong =3D rds_cong_from_addr(&conn->c_faddr);
+=09int ret;
=20
-=09if (!(conn->c_lcong && conn->c_fcong))
-=09=09return -ENOMEM;
+=09conn->c_lcong =3D rds_cong_from_addr(rds_conn_net(conn), &conn->c_laddr=
);
+=09if (IS_ERR(conn->c_lcong)) {
+=09=09ret =3D PTR_ERR(conn->c_lcong);
+=09=09conn->c_lcong =3D NULL;
+=09=09return ret;
+=09}
+
+=09conn->c_fcong =3D rds_cong_from_addr(rds_conn_net(conn), &conn->c_faddr=
);
+=09if (IS_ERR(conn->c_fcong)) {
+=09=09ret =3D PTR_ERR(conn->c_fcong);
+=09=09conn->c_fcong =3D NULL;
+=09=09rds_cong_put_maps(conn);
+=09=09return ret;
+=09}
=20
 =09return 0;
 }
@@ -267,6 +306,10 @@ void rds_cong_map_updated(struct rds_cong_map *map, ui=
nt64_t portmask)
=20
 =09=09read_lock_irqsave(&rds_cong_monitor_lock, flags);
 =09=09list_for_each_entry(rs, &rds_cong_monitor, rs_cong_list) {
+=09=09=09if (sock_net(rds_rs_to_sk(rs))->net_cookie !=3D
+=09=09=09    map->m_net_cookie)
+=09=09=09=09continue;
+
 =09=09=09spin_lock(&rs->rs_lock);
 =09=09=09rs->rs_cong_notify |=3D (rs->rs_cong_mask & portmask);
 =09=09=09rs->rs_cong_mask &=3D ~portmask;
@@ -356,13 +399,17 @@ void rds_cong_remove_socket(struct rds_sock *rs)
=20
 =09/* update congestion map for now-closed port */
 =09spin_lock_irqsave(&rds_cong_lock, flags);
-=09map =3D rds_cong_tree_walk(&rs->rs_bound_addr, NULL);
+=09map =3D rds_cong_tree_walk(sock_net(rds_rs_to_sk(rs)),
+=09=09=09=09 &rs->rs_bound_addr, NULL);
+=09if (map)
+=09=09refcount_inc(&map->m_refcount);
 =09spin_unlock_irqrestore(&rds_cong_lock, flags);
=20
 =09if (map && rds_cong_test_bit(map, rs->rs_bound_port)) {
 =09=09rds_cong_clear_bit(map, rs->rs_bound_port);
 =09=09rds_cong_queue_updates(map);
 =09}
+=09rds_cong_put_map(map);
 }
=20
 int rds_cong_wait(struct rds_cong_map *map, __be16 port, int nonblock,
@@ -396,20 +443,51 @@ int rds_cong_wait(struct rds_cong_map *map, __be16 po=
rt, int nonblock,
 =09=09=09=09=09!rds_cong_test_bit(map, port));
 }
=20
-void rds_cong_exit(void)
+static int __net_init rds_cong_net_init(struct net *net)
 {
-=09struct rb_node *node;
+=09struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
+
+=09rn->tree =3D RB_ROOT;
+=09return 0;
+}
+
+static void __net_exit rds_cong_net_exit(struct net *net)
+{
+=09struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
 =09struct rds_cong_map *map;
-=09unsigned long i;
+=09struct rb_node *node;
+=09unsigned long flags;
=20
-=09while ((node =3D rb_first(&rds_cong_tree))) {
+=09spin_lock_irqsave(&rds_cong_lock, flags);
+=09rn->exiting =3D true;
+=09while ((node =3D rb_first(&rn->tree))) {
 =09=09map =3D rb_entry(node, struct rds_cong_map, m_rb_node);
-=09=09rdsdebug("freeing map %p\n", map);
-=09=09rb_erase(&map->m_rb_node, &rds_cong_tree);
-=09=09for (i =3D 0; i < RDS_CONG_MAP_PAGES && map->m_page_addrs[i]; i++)
-=09=09=09free_page(map->m_page_addrs[i]);
-=09=09kfree(map);
+=09=09rb_erase(node, &rn->tree);
+=09=09spin_unlock_irqrestore(&rds_cong_lock, flags);
+
+=09=09rds_cong_put_map(map);
+=09=09cond_resched();
+
+=09=09spin_lock_irqsave(&rds_cong_lock, flags);
 =09}
+=09spin_unlock_irqrestore(&rds_cong_lock, flags);
+}
+
+static struct pernet_operations rds_cong_net_ops =3D {
+=09.init =3D rds_cong_net_init,
+=09.exit =3D rds_cong_net_exit,
+=09.id =3D &rds_cong_net_id,
+=09.size =3D sizeof(struct rds_cong_net),
+};
+
+int rds_cong_init(void)
+{
+=09return register_pernet_subsys(&rds_cong_net_ops);
+}
+
+void rds_cong_exit(void)
+{
+=09unregister_pernet_subsys(&rds_cong_net_ops);
 }
=20
 /*
diff --git a/net/rds/connection.c b/net/rds/connection.c
index 8c4df7d..bec7466 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -262,6 +262,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09}
 =09conn->c_path =3D kzalloc_objs(struct rds_conn_path, npaths, gfp);
 =09if (!conn->c_path) {
+=09=09rds_cong_put_maps(conn);
 =09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09conn =3D ERR_PTR(-ENOMEM);
 =09=09goto out;
@@ -292,6 +293,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09ret =3D rds_cong_get_maps(conn);
 =09if (ret) {
 =09=09kfree(conn->c_path);
+=09=09rds_cong_put_maps(conn);
 =09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09conn =3D ERR_PTR(ret);
 =09=09goto out;
@@ -320,6 +322,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09=09=09=09 * does, reset/destroy the connection.
 =09=09=09=09 */
 =09=09=09=09kfree(conn->c_path);
+=09=09=09=09rds_cong_put_maps(conn);
 =09=09=09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09=09=09conn =3D ERR_PTR(-EOPNOTSUPP);
 =09=09=09=09goto out;
@@ -355,6 +358,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09if (ret) {
 =09=09rcu_read_unlock();
 =09=09free_cp =3D conn->c_path;
+=09=09rds_cong_put_maps(conn);
 =09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09conn =3D ERR_PTR(ret);
 =09=09goto out;
@@ -383,6 +387,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09=09=09 */
 =09=09=09rds_conn_free_transport_data(conn, npaths);
 =09=09=09free_cp =3D conn->c_path;
+=09=09=09rds_cong_put_maps(conn);
 =09=09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09=09conn =3D ERR_PTR(-ENETDOWN);
 =09=09} else if (rcu_access_pointer(parent->c_passive)) {
@@ -391,6 +396,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09=09=09passive =3D rds_conn_passive_locked(parent);
 =09=09=09rds_conn_free_transport_data(conn, npaths);
 =09=09=09free_cp =3D conn->c_path;
+=09=09=09rds_cong_put_maps(conn);
 =09=09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09=09/* A passive conn still installed here cannot have
 =09=09=09 * its own destroy begun: rds_conn_destroy() sets
@@ -423,6 +429,7 @@ static struct rds_connection *__rds_conn_create(struct =
net *net,
 =09=09if (found) {
 =09=09=09rds_conn_free_transport_data(conn, npaths);
 =09=09=09free_cp =3D conn->c_path;
+=09=09=09rds_cong_put_maps(conn);
 =09=09=09kmem_cache_free(rds_conn_slab, conn);
 =09=09=09conn =3D found;
 =09=09} else {
@@ -688,6 +695,7 @@ static void rds_conn_destroy_fini(struct kref *kref)
 =09=09rds_conn_path_free(&conn->c_path[i]);
=20
 =09kfree(conn->c_path);
+=09rds_cong_put_maps(conn);
 =09kmem_cache_free(rds_conn_slab, conn);
=20
 =09/* only after everything the transport module owns has been
@@ -840,11 +848,7 @@ void rds_conn_destroy(struct rds_connection *conn)
 =09=09BUG_ON(!list_empty(&cp->cp_retrans));
 =09}
=20
-=09/*
-=09 * The congestion maps aren't freed up here.  They're
-=09 * freed by rds_cong_exit() after all the connections
-=09 * have been freed.
-=09 */
+=09/* Keep the map references until the connection's final free. */
 =09rds_cong_remove_conn(conn);
=20
 =09/* Drop the reference our c_passive pointer held, if any, and
diff --git a/net/rds/rds.h b/net/rds/rds.h
index f476168..2814c68 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -63,6 +63,8 @@ void rdsdebug(char *fmt, ...)
 struct rds_cong_map {
 =09struct rb_node=09=09m_rb_node;
 =09struct in6_addr=09=09m_addr;
+=09u64=09=09=09m_net_cookie;
+=09refcount_t=09=09m_refcount;
 =09wait_queue_head_t=09m_waitq;
 =09struct list_head=09m_conn_list;
 =09unsigned long=09=09m_page_addrs[RDS_CONG_MAP_PAGES];
@@ -828,7 +830,9 @@ int rds_bind_lock_init(void);
 void rds_bind_lock_destroy(void);
=20
 /* cong.c */
+int rds_cong_init(void);
 int rds_cong_get_maps(struct rds_connection *conn);
+void rds_cong_put_maps(struct rds_connection *conn);
 void rds_cong_add_conn(struct rds_connection *conn);
 void rds_cong_remove_conn(struct rds_connection *conn);
 void rds_cong_set_bit(struct rds_cong_map *map, __be16 port);

