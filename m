Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693562;
	b=aFeQIK/Dmj8V7gqp6u+IeCQelx10xdvpCuNSCKCn/KRnRjHK+SPQYIlsxynTuqCT7U4d
	 ke8tbmjTFfgtzwcFL0rXatoT8BnNAjN8OhKAml2QtAjkYWyrrTtAtOR5q1A6Rv75ejDeJ
	 1mvhbdIco76406ulSr8PXM4ILog8mFkCaQKF4FGOUnUia33Kd+J5qgTjJtI2a65ZTqF9g
	 4dOfSO3+N+bMIzwgSLDGkodaVQwrELP1/b5rD7/0g9oTCJ758f2GfKUZXIGU4Oexg7Mn6
	 gSIW6e0NmvDjDAtR7znhQlBUexTbHa7I7oiTTBYTkayLm9BujMRz1E7TQSefZi9hSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693562;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=E0nPJgij6pIDKaTkpFAnLwrWFW+a7Bel3Gta+OoVSMg=;
	b=A7AkStmJy6pzC7kZ41VkssuKPEqVuR2+sGqFYca27P7JeiTq0oqxXN40PU3lycKN8kSh
	 5G54PUW65Q02NJzaHoJqkBfQbgQXewZhVhaRaUtu9o4jlfBVaePGYWTaQS1uhu1EO2HuY
	 TV3C6Eb578iAHxFeBaL29XDPg71/t8uEXLZaY87WjheslxTmOXNRKqD1ktj6WlGlUGqci
	 vWBKSoucmSLuU7q930tJCBAzQAKfXE/8NoaF1djABEMXqz2tJMA0y7l1e7VGCac4TT39z
	 U698i6P8QmzxkJpU/Ni85YIcyPdB3hGVTFWQAeJypSJyg/K0mhFpEUEvfiZAyDJqYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="ke+0/oQi";
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFFB606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 05:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=ke+0/oQi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693559; x=1798952759;
	bh=E0nPJgij6pIDKaTkpFAnLwrWFW+a7Bel3Gta+OoVSMg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ke+0/oQi7Gd7hxsd2poIeuXfvrmq0q/pPDbnfep4KLgJtRMVNGe3TkcautJvy7EzN
	 PLpB+t/OBWBlq+HYNItXUJViSbSCVz3gnE70QBsFpKlnGqxOKVcdNJSd+2omIdW2dB
	 VApQCMbw7zh/GlFDkSbxieXsHSMKRqmWD8pdxHKfklMVGBU8Ocb/taTWB3cWuxT77a
	 L5+gjde/mpCI9VZuYF/+dWFlFETF24z1NbGWXqv6LZLeAf1iY7yaQ29FzNrNVr1Fuz
	 H/wR5yvjjRJ9/tyisI2heklkaerbDpEDp2L/4QxRBGk2dNo5zErXKWPmZKxFoI2NmV
	 e/ENhVaNFNVug==
Date: Thu, 31 Dec 2026 05:05:54 +0000
To: linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>
Subject: [PATCH v2] RDMA/cma: Include netns in the neighbour update lookup key
Message-ID: <20261231.bug106.v2.signoff.16953b7f5bffe8db@jaeyeong.cc>
In-Reply-To: <20261227.bug106.4c8b28e70acffb41@jaeyeong.cc>
References: <20261227.bug106.4c8b28e70acffb41@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: f89f59ba78f604f19d88842d405aa75f88bb59fb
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

The global id_table groups CM IDs by bound interface index and
destination IP address. cma_netevent_callback() uses the same key to find
connections affected by a neighbour update. Interface indices and IP
addresses can be identical in different network namespaces.

A neighbour update in one namespace can therefore select CM IDs from
another namespace. If the hardware address differs, the callback queues
RDMA_CM_EVENT_UNREACHABLE with -ETIMEDOUT for those unrelated IDs.

Include the namespace cookie in the tree comparison before the
interface index and address. Use the CM ID's referenced namespace when
inserting and removing entries, and the neighbour device's namespace
when handling either IPv4 or IPv6 updates. This keeps IDs from distinct
namespaces in separate tree entries even when the other key fields
match.

This issue was found with static analysis.

Fixes: fc008bdbf1cd ("RDMA/core: Add an rb_tree that stores cm_ids sorted b=
y ifindex and remote IP")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 drivers/infiniband/core/cma.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d..7179794 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -453,14 +453,19 @@ static int cma_igmp_send(struct net_device *ndev, uni=
on ib_gid *mgid, bool join)
 =09return (in_dev) ? 0 : -ENODEV;
 }
=20
-static int compare_netdev_and_ip(int ifindex_a, struct sockaddr *sa,
+static int compare_netdev_and_ip(struct net *net_a, int ifindex_a,
+=09=09=09=09 struct sockaddr *sa,
 =09=09=09=09 struct id_table_entry *entry_b)
 {
 =09struct rdma_id_private *id_priv =3D list_first_entry(
 =09=09&entry_b->id_list, struct rdma_id_private, id_list_entry);
 =09int ifindex_b =3D id_priv->id.route.addr.dev_addr.bound_dev_if;
+=09struct net *net_b =3D id_priv->id.route.addr.dev_addr.net;
 =09struct sockaddr *sb =3D cma_dst_addr(id_priv);
=20
+=09if (net_a->net_cookie !=3D net_b->net_cookie)
+=09=09return net_a->net_cookie > net_b->net_cookie ? 1 : -1;
+
 =09if (ifindex_a !=3D ifindex_b)
 =09=09return (ifindex_a > ifindex_b) ? 1 : -1;
=20
@@ -499,6 +504,7 @@ static int cma_add_id_to_tree(struct rdma_id_private *n=
ode_id_priv)
 =09while (*new) {
 =09=09this =3D container_of(*new, struct id_table_entry, rb_node);
 =09=09result =3D compare_netdev_and_ip(
+=09=09=09node_id_priv->id.route.addr.dev_addr.net,
 =09=09=09node_id_priv->id.route.addr.dev_addr.bound_dev_if,
 =09=09=09cma_dst_addr(node_id_priv), this);
=20
@@ -527,7 +533,8 @@ unlock:
 }
=20
 static struct id_table_entry *
-node_from_ndev_ip(struct rb_root *root, int ifindex, struct sockaddr *sa)
+node_from_ndev_ip(struct rb_root *root, struct net *net, int ifindex,
+=09=09  struct sockaddr *sa)
 {
 =09struct rb_node *node =3D root->rb_node;
 =09struct id_table_entry *data;
@@ -535,7 +542,7 @@ node_from_ndev_ip(struct rb_root *root, int ifindex, st=
ruct sockaddr *sa)
=20
 =09while (node) {
 =09=09data =3D container_of(node, struct id_table_entry, rb_node);
-=09=09result =3D compare_netdev_and_ip(ifindex, sa, data);
+=09=09result =3D compare_netdev_and_ip(net, ifindex, sa, data);
 =09=09if (result < 0)
 =09=09=09node =3D node->rb_left;
 =09=09else if (result > 0)
@@ -556,7 +563,7 @@ static void cma_remove_id_from_tree(struct rdma_id_priv=
ate *id_priv)
 =09if (list_empty(&id_priv->id_list_entry))
 =09=09goto out;
=20
-=09data =3D node_from_ndev_ip(&id_table,
+=09data =3D node_from_ndev_ip(&id_table, id_priv->id.route.addr.dev_addr.n=
et,
 =09=09=09=09 id_priv->id.route.addr.dev_addr.bound_dev_if,
 =09=09=09=09 cma_dst_addr(id_priv));
 =09if (!data)
@@ -5281,14 +5288,16 @@ static int cma_netevent_callback(struct notifier_bl=
ock *self,
=20
 =09=09neigh_sock_6.sin6_family =3D AF_INET6;
 =09=09neigh_sock_6.sin6_addr =3D *(struct in6_addr *)neigh->primary_key;
-=09=09ips_node =3D node_from_ndev_ip(&id_table, neigh->dev->ifindex,
+=09=09ips_node =3D node_from_ndev_ip(&id_table, dev_net(neigh->dev),
+=09=09=09=09=09     neigh->dev->ifindex,
 =09=09=09=09=09     (struct sockaddr *)&neigh_sock_6);
 =09} else if (neigh->tbl->family =3D=3D AF_INET) {
 =09=09struct sockaddr_in neigh_sock_4;
=20
 =09=09neigh_sock_4.sin_family =3D AF_INET;
 =09=09neigh_sock_4.sin_addr.s_addr =3D *(__be32 *)(neigh->primary_key);
-=09=09ips_node =3D node_from_ndev_ip(&id_table, neigh->dev->ifindex,
+=09=09ips_node =3D node_from_ndev_ip(&id_table, dev_net(neigh->dev),
+=09=09=09=09=09     neigh->dev->ifindex,
 =09=09=09=09=09     (struct sockaddr *)&neigh_sock_4);
 =09} else
 =09=09goto out;

