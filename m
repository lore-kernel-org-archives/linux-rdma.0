Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434324;
	b=EBrArsZacAG8hyz4despPiY4D4+Am9IkgppVdtOCbdz4MDv00t8Z4JrDqLcgJAOaVn0m
	 +RkoU+CpT4M5FYFw0KA3K67F32Hr9NLerQGn9cCX+VRd3wWRolLwXtANuB/u5/jWvAMTu
	 QryUJYbapUwBkFPKKm4VTyZEmJvZI6cqOdxZWsAiNu8vYGdQhmJ8F9Q8me7hOaLcovd86
	 mQnusAtjBa8wDRraQTbXGDIWeOGsZFbjPqRAX1TP96VjtOWiBe7oZ2hOsiXJhZySdo6++
	 i0MbeUErMjkGxzqpRmAAEaUHsgVjwl+97JVvhwmUQLo3eXK9/XmyC7hefSvGt26DSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
	b=VQSgElA/hsZsoFYkPD7kh9SOMTv+Yt8aviEy6+gpwDIiif5NU2fjhOZ66VYl5AV4XbQ1
	 zXY3M0Q98DBMAxG1ahdczC2Pjzmkuygse/7ArbZhPtVyvMUDl/HcnlEnwLFeAQ3bh26z5
	 kC/aE5UZa7AqebE6uNoRs1F/NrUcEW+m51/m1VEGxdQpzsCkzvQ6O3LpiYGHgHGp9MXCY
	 zQ3SNpFL3UCh/szXVObRSDbgNsUjgxqNHvoK8QZvgJX5ovE6JtroPBhsz7wsxQf6BlmPj
	 DGP1OE5NsblSISUSZgFmycyEet1zRiu52dj0OMrpdh7TDk/u98xsfrpu5taaJTY0TYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTOJonyU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D665F606A326
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D665F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTOJonyU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so13217875ad.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 07:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434323; x=1798039123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
        b=xTOJonyUau+5uUXoIJJ9WGl151mnz0f4rjE13nL/PIZee9rKt/hN+MQlQ4UUQ4cWNP
         b/TCNlEBa8MNg+EbguLXix4SfYrGpAIjOb0GsYFFIbeKyYG7xvQEn17WafTUOUwTvTNN
         wFeEXhLphED0CGgOE3WOijpYFEuVyNbKXc+M8XSq5WNIfcfC+2bv9IAcQ2On2xDGYfMW
         mOlo3L55np00FNBt2J2RJ0Mn9+LkAvnW4sgQtsMW9ijEUwf51OmDzOX0V+1GFzYiA6JA
         FNeZy8D0u2nAJapA2i6QQ6hLFz36X79iHIWmbud/LLHHdQy9Dj2UI/kHBziN9VDw6The
         U+SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434323; x=1798039123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
        b=V3on92lt3Y5rQFJuqOGbOpRw/ObhGD3l6//Y1v0LsacnsCeTEoy/JpY0iYybGYYqQM
         15tptqFWE2vIAFp5nPpEOiHHsTioabQQBbM3xKa9Fw4tH3MEMbrKIWVEyhRanXkq8FyK
         ua3FhCC46f9OdWLq81rKOLLYZ2yhBkHsyDycbZWYJL6OQPN4cX/fXW0HivFxp2nZM68b
         4JEzra5sl5WiaygZQsNSQnuA1ODo6e5fyGVP1EMiHZesWd8RN+1nxKzb4zbbn+27Kom1
         tXqVm0GyfsmwrVocF8k4PBv4uIzxcbxCqHh0em6MPyW1kGycRVG509HuL0lbU1/7iSNL
         zbeA==
X-Forwarded-Encrypted: i=1; AL+hErGynxckcGxZcW/ieI6/Kr2aFQC2tM7EktDybJvbP892fqjN0IrpgAsLhvRKa7a3/cEvKsDqTXMu+Znz@vger.kernel.org
X-Gm-Message-State: AB4q+uHK65c652GYeFMrItoTe/bgBwqJ3uVfW1Q0eEkVxufGzrI4zaVe
	BXXVDMzhCF6R1ogSeoBVffDzxYexfDHl/88e6JTQiZ4iRhIxIiMjtC6pe85/01OxtnrOloqN
X-Gm-Gg: AZFdTZdOdMu2H7dX/tGbkkcidOv/y9Bi2uAgI3ewK+TjkS2IAhOUeUDdvs7R6v3/p0j
	6tNJ0eHVD0LvhhtNXRsRD8lAsI/qLPC3nuw4p3lkWER9aOtYdFS9/p4HlNy/jtnvhgU/Ek+DAfi
	NY/r2n7hGnStQTrQpogXJ5hJO9di/EUUX22ESBPJHQ0Ie+2gPmvYqRrmOc1cbBt1UmOn5Hd+oQz
	42BZi/cYC5QW0z0Q6uA3fbZcbo1+M49CyjChZgwq0t4mBppNu22wR2bOFeIiFlwjrQD5Gcj1rZe
	zmyZQoDABSYu9mJCl0Tto85jC5aLyY+YaNIYQZspWPog9Th/plPFx2oPBSQI9lZ6vedLEYKkDTF
	5Bqv2k9Pvd5ETQ7TotZGeIqEetMODsQSRM2W2JnGbx4zGDZalIsoJuuBaWPN0hgVX6awNbHOrUM
	cULHELDFveTabTg/Ynut6RYs3P1grpMxZ902De3bQJmMoeKU5Xn4s1k3KC9nnIkxvNP2cADlqc8
	R5LNsnIUCSWCml3reuu7Mc8rv8Ks/zKSs4TVRLCDOeNlnAPug+M9111v+fh8LFv748r8QTUPxyf
	prkI5wzUbA/fsEumuNfivn3k1eDo68QRVIdQ+Pby0BjxSX0kYFGGrOqTd1Q+YUPMqOqaHMC8rrg
	2/b5e3cTV37aB2MwfzOCAM2s4qw==
X-Received: by 2002:a17:902:ebc1:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f52121d4f7mr24011925ad.14.1797434323032;
        Wed, 16 Dec 2026 07:18:43 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:42 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 2/4] net: rtnetlink: Check request credentials in cross-netns newlink/changelink
Date: Wed, 16 Dec 2026 23:18:14 +0800
Message-ID: <20261216151816.29692-3-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

In rtnl_link_ops newlink and changelink callbacks,
rtnl_dev_link_net_capable() checks CAP_NET_ADMIN in link_net via
ns_capable(), which only tests the task issuing the request, not the
creator of the netlink socket.  If a request is sent on a socket opened
by an unprivileged process (or in an unprivileged user namespace) and a
privileged task performs the send, the check passes even though the
socket creator lacks CAP_NET_ADMIN in link_net.

For implicit-destination messages with a request skb, use
netlink_ns_capable() so both the socket creator and sender are
checked, matching the netlink credential model. In-kernel
callers without an skb keep the ns_capable() fallback.

This follows the skb-aware changelink and newlink paths. RMNET
ndo_add_slave and ndo_del_slave callbacks are outside this series:
they have no request skb, pass NULL and retain the existing check.
Depends on the preceding rtnl_link_ops callback change.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 8165f7ff57d9 ("net: ip_gre: require CAP_NET_ADMIN in the device netns for changelink")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c |  6 +++---
 drivers/net/geneve.c                               |  2 +-
 drivers/net/macsec.c                               |  2 +-
 drivers/net/macvlan.c                              |  4 ++--
 drivers/net/vxlan/vxlan_core.c                     |  2 +-
 include/net/rtnetlink.h                            |  3 ++-
 net/core/rtnetlink.c                               | 12 +++++++++---
 net/ipv4/ip_gre.c                                  |  4 ++--
 net/ipv4/ip_vti.c                                  |  2 +-
 net/ipv4/ipip.c                                    |  2 +-
 net/ipv6/ip6_gre.c                                 |  4 ++--
 net/ipv6/ip6_tunnel.c                              |  2 +-
 net/ipv6/ip6_vti.c                                 |  2 +-
 net/ipv6/sit.c                                     |  2 +-
 net/xfrm/xfrm_interface_core.c                     |  2 +-
 15 files changed, 29 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 8158380e7e4d..93f868755b2f 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -313,7 +313,7 @@ static int rmnet_changelink(const struct sk_buff *skb,
 	if (!rmnet_is_real_dev_registered(real_dev))
 		return -ENODEV;
 
-	if (!rtnl_dev_link_net_capable(dev, dev_net(real_dev))) {
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(real_dev))) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "request modifies device in another netns");
 		return -EPERM;
@@ -446,7 +446,7 @@ int rmnet_add_bridge(struct net_device *rmnet_dev,
 	struct rmnet_port *port, *slave_port;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev))) {
+	if (!rtnl_dev_link_net_capable(NULL, slave_dev, dev_net(real_dev))) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "request modifies device in another netns");
 		return -EPERM;
@@ -504,7 +504,7 @@ int rmnet_del_bridge(struct net_device *rmnet_dev,
 	struct net_device *real_dev = priv->real_dev;
 	struct rmnet_port *port;
 
-	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev)))
+	if (!rtnl_dev_link_net_capable(NULL, slave_dev, dev_net(real_dev)))
 		return -EPERM;
 
 	port = rmnet_get_port_rtnl(slave_dev);
diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 6e924e11a422..4b8d71fcfe21 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -2472,7 +2472,7 @@ static int geneve_changelink(const struct sk_buff *skb,
 	struct geneve_config *cfg;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, geneve->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, geneve->net))
 		return -EPERM;
 
 	/* If the geneve device is configured for metadata (or externally
diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 102fb73e6b7c..687ad9ec3b09 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -4001,7 +4001,7 @@ static int macsec_changelink_check_netns(const struct sk_buff *skb,
 		reaches_real_dev = true;
 
 	if (!reaches_real_dev ||
-	    rtnl_dev_link_net_capable(dev, dev_net(macsec->real_dev)))
+	    rtnl_dev_link_net_capable(skb, dev, dev_net(macsec->real_dev)))
 		return 0;
 
 	NL_SET_ERR_MSG(extack,
diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 56cc0b786f9a..b0509b352d32 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1508,7 +1508,7 @@ int macvlan_common_newlink(struct net_device *dev,
 	 */
 	if (netif_is_macvlan(lowerdev)) {
 		lowerdev = macvlan_dev_real_dev(lowerdev);
-		if (!rtnl_dev_link_net_capable(dev, dev_net(lowerdev))) {
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(lowerdev))) {
 			NL_SET_ERR_MSG(extack,
 				       "Creating a macvlan on a lower device in another network namespace requires CAP_NET_ADMIN in that namespace");
 			return -EPERM;
@@ -1655,7 +1655,7 @@ static int macvlan_changelink(const struct sk_buff *skb,
 
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
-	    !rtnl_dev_link_net_capable(dev, dev_net(vlan->lowerdev))) {
+	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
 		NL_SET_ERR_MSG(extack,
 			       "Changing shared macvlan port settings requires CAP_NET_ADMIN in the lower device network namespace");
 		return -EPERM;
diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 8b5ce7e8afeb..4eca9fbabf61 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -4568,7 +4568,7 @@ static int vxlan_changelink(const struct sk_buff *skb,
 
 	cfg = rtnl_dereference(vxlan->cfg);
 
-	if (!rtnl_dev_link_net_capable(dev, vxlan->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, vxlan->net))
 		return -EPERM;
 
 	err = vxlan_nl2conf(tb, data, dev, &conf, true, extack);
diff --git a/include/net/rtnetlink.h b/include/net/rtnetlink.h
index 58fc8f60ed7e..8450d171085b 100644
--- a/include/net/rtnetlink.h
+++ b/include/net/rtnetlink.h
@@ -259,7 +259,8 @@ int rtnl_configure_link(struct net_device *dev, const struct ifinfomsg *ifm,
 int rtnl_nla_parse_ifinfomsg(struct nlattr **tb, const struct nlattr *nla_peer,
 			     struct netlink_ext_ack *exterr);
 struct net *rtnl_get_net_ns_capable(struct sock *sk, int netnsid);
-bool rtnl_dev_link_net_capable(const struct net_device *dev,
+bool rtnl_dev_link_net_capable(const struct sk_buff *skb,
+			       const struct net_device *dev,
 			       const struct net *link_net);
 
 #define MODULE_ALIAS_RTNL_LINK(kind) MODULE_ALIAS("rtnl-link-" kind)
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 4767a8775c5a..8b678380f7e2 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -2509,11 +2509,17 @@ struct net *rtnl_get_net_ns_capable(struct sock *sk, int netnsid)
 }
 EXPORT_SYMBOL_GPL(rtnl_get_net_ns_capable);
 
-bool rtnl_dev_link_net_capable(const struct net_device *dev,
+/* Callers without a request skb pass NULL to check only the current task. */
+bool rtnl_dev_link_net_capable(const struct sk_buff *skb,
+			       const struct net_device *dev,
 			       const struct net *link_net)
 {
-	return net_eq(link_net, dev_net(dev)) ||
-	       ns_capable(link_net->user_ns, CAP_NET_ADMIN);
+	if (net_eq(link_net, dev_net(dev)))
+		return true;
+	if (skb)
+		return netlink_ns_capable(skb, link_net->user_ns,
+					  CAP_NET_ADMIN);
+	return ns_capable(link_net->user_ns, CAP_NET_ADMIN);
 }
 EXPORT_SYMBOL_GPL(rtnl_dev_link_net_capable);
 
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index ad0a8eb65b23..d52e5bca91f0 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -1463,7 +1463,7 @@ static int ipgre_changelink(const struct sk_buff *skb, struct net_device *dev,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (data && data[IFLA_GRE_COLLECT_METADATA] && !t->collect_md) {
@@ -1502,7 +1502,7 @@ static int erspan_changelink(const struct sk_buff *skb,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (data && data[IFLA_GRE_COLLECT_METADATA] && !t->collect_md) {
diff --git a/net/ipv4/ip_vti.c b/net/ipv4/ip_vti.c
index abb47913bfa6..f880078f9961 100644
--- a/net/ipv4/ip_vti.c
+++ b/net/ipv4/ip_vti.c
@@ -596,7 +596,7 @@ static int vti_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct ip_tunnel_parm_kern p;
 	__u32 fwmark = t->fwmark;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	vti_netlink_parms(data, &p, &fwmark);
diff --git a/net/ipv4/ipip.c b/net/ipv4/ipip.c
index e3955e8015c1..29f5397ee2fc 100644
--- a/net/ipv4/ipip.c
+++ b/net/ipv4/ipip.c
@@ -505,7 +505,7 @@ static int ipip_changelink(const struct sk_buff *skb, struct net_device *dev,
 	bool collect_md;
 	__u32 fwmark = t->fwmark;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 8fd7e98fd4b5..556c86476516 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -2084,7 +2084,7 @@ static int ip6gre_changelink(const struct sk_buff *skb,
 
 	ign = net_generic(t->net, ip6gre_net_id);
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	mutex_lock(&ign->tunnels_lock);
@@ -2347,7 +2347,7 @@ static int ip6erspan_changelink(const struct sk_buff *skb,
 	struct ip6gre_net *ign;
 	int err = 0;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	ign = net_generic(t->net, ip6gre_net_id);
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 54ea3f762d80..dbefcb44c629 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -2118,7 +2118,7 @@ static int ip6_tnl_changelink(const struct sk_buff *skb,
 	struct ip6_tnl_net *ip6n = net_generic(net, ip6_tnl_net_id);
 	struct ip_tunnel_encap ipencap;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	if (dev == ip6n->fb_tnl_dev) {
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index ff46fdae43de..a9e4598ceafb 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -1046,7 +1046,7 @@ static int vti6_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct __ip6_tnl_parm p;
 	struct vti6_net *ip6n;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	ip6n = net_generic(net, vti6_net_id);
diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index f5144123b6da..5b0eec0662e8 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1764,7 +1764,7 @@ static int ipip6_changelink(const struct sk_buff *skb,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	if (dev == sitn->fb_tunnel_dev)
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 4921b40ecbcd..d6f5ed14b3fc 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -887,7 +887,7 @@ static int xfrmi_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct net *net = xi->net;
 	struct xfrm_if_parms p = {};
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	xfrmi_netlink_parms(data, &p);
