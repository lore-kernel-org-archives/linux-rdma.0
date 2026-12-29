Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541645;
	b=wmkfkwmVl24PCbeBiVjoCLsaTHvKnTOXh/bqu67O9TQOnS3C3VoLa2RodKwWoimfv+Ge
	 6o54SqYBDahEMIl3vZLmXGvGkrtThp576x6SWr+Obxj9n3IbwykFpiLRaIh2Snf139Htg
	 4w8krA+XIW1G6OuMqf9L521EE97pnXzZDzQg0n1YbAYrMqFrF5J6PCYSwRtZvTYLMV1ia
	 vFaJIHh3OmnhZ3GmB3gfxKw/vRv4CS8uMjFIHAeeNgBHeuzzd2DKa378FYlUDBbVUzOlM
	 Bk0ZaNi8SmpwHXK9P3r7tw2aPwj+yaIc0aWtef+7vikuk1To/A47XeKzvJMEctlSMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541645;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FYbJdw0JtSkvfcF5VJ5QYYETKoawGvsOfMtuJPViIfM=;
	b=dJTXXkALF/kDvXUojA6wSWqersOHB48JMgU8TP0NdSAI8Z3hfN+8T8Z5cYg4kYbpqPW6
	 VRC8g3MWWT4PoN/TV/7iwQr4/AblexglRy2H/sE0DZGeXnGHhw/PW3blNoyC0g9elbFVs
	 ZOURKnbJ77Rx7NQn5AEvWgkbu4xrbSiOHMnyPbb64JQt462HYRbsHf7Sk3bc/v7zFZOz/
	 qCocrmOV/7qFW805ZjnPB0NZLrJluf7pJqzP7P33MBHqZRZR72Qhf0/JgrdRmmEq76OPq
	 2rwaflXAFIedsnZK07fCh9tT7maaTB4P73PaEGcw1llVuzxGLV7td5n8fJgiOmo/sbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ykrdmiaf;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E74E606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 10:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E74E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ykrdmiaf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798541638; bh=FYbJdw0JtSkvfcF5VJ5QYYETKoawGvsOfMtuJPViIfM=;
	h=From:To:Cc:Subject:Date;
	b=YkrdmiafrHiAlebIkbqGJsZi2tCi1DcjNM2ieIKUZQpLncXbVBoOHLG7o/vNUzbvT
	 GWRKRYbi6NVndqebCXamqtr/mLLTochADWJBWX9ds+8rlzwtNYU+iNpIqqSom9Me9P
	 QNf5htXOa5UJd02r3UzoyhBZ+qq8F0tg6o/LALCs=
Received: from martis.localdomain ([110.178.11.222])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id D73AE28C; Tue, 29 Dec 2026 18:53:51 +0800
X-QQ-mid: xmsmtpt1798541631tba16f2z1
Message-ID: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JunDDrblesPDL7Mow9oEToiXrAE7egXJVZrDbE3wf/Ha41kyKHKZ
	 m3rh/USdNfeojuxm7h49WpawuduAUmqySkfF+kMLbL0QieKQMf5ML1iqtFsT5/oSy7XK7cJGp6kb
	 IJsD9YNJl8geztRbWzlI1SvghGmbbsftktFIM0IwMmOwODzcLax/zZ291DRL6f9cXkMjtfP/O/C9
	 XeclOBFNJ7Ir+EVYbpE01p3kUm4MUZZTJ9UMnNSRLBFibpvn9Mdg5qp43mRnN70utfoDOhzD3K/X
	 PIb7P6CrgrkQVfDsIyAsWwFrviIop8+7DdfNcXOyEqgYwMSLtqe/EIsZxmjwn0cjBl//QcIKvyxp
	 uEjk2g49+JDHEDdDsGJGhsg/gYz4SE2UMS9yY3UAV5FqK/YBURj5/2GaH0QTBCeEVDHkJDGFWHoo
	 b5py2AYvKdU/DD34TR77jxK8n6skTwiKscqCLoBzL4wGV4AMSSE6OSi/FeWwvG0kMaugeB2cKpYH
	 Vm0dK1ciu2Wnnkj6skjwOz5RsPPrP/QTpOKBs7V2FKS47jq9SwSJrP0Mox0s2uKL0Ea/s01xKbT0
	 rx+6HevU/z0GvIDwFMHw2CuEAw4846M/SBNibzXaULkGDFyL8RW+k25v90QLTRJG9Q+koJbfP+3L
	 uzdsHSHdiz0gU/zMD02Mdz48yUQmjj85islTBWcmoa0w3M+P4/hD+uDp7CPwyxgwwU4Bfl1uKsC2
	 P3xwC1aXgj/9igCPY6/AfEp8o44lCosV5yHKpJrGIqurEKgseLcu/KanXzWXJ4ds4j1kfycPB2qZ
	 A+7ke714EfA1MUFQlxqlqKYLyxN6hSUQajbUKu0qXQVNuooeV8S+zogGzYHKIqZgEo4YrQ+WuwHx
	 QgqUtFO66hXjGh04hFKK+Yq2qw1Biye5t+rP4fBl3csl9tO6TPCGpFguqcBSML+gKxdiK/MQcis7
	 7TcRqwBBIc/PoawfdDi85W+tzGg9yRUnZ7iiLm3BY63KTEt9aB8oa+kvzaAWyYwZfNlwjv8ynMxZ
	 4mKOgSP5Vn0qO4n2OoaSnIODHaSpMQCAkdSbZX8MV6puzOXmcpVMMntsN5nQMrsatXQldRBTEZCU
	 QNprcjhl8lLnRUdeKOGR1ayvHCBKWZ1NF/pGtH
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Haoxiang Lin <1328216639@qq.com>
To: linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Shirong Qu <qc_n3ep@outlook.com>, Haoxiang Lin <1328216639@qq.com>
Subject:
 [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before dev_mc_add/del
Date: Tue, 29 Dec 2026 05:53:48 -0500
X-OQ-MSGID: <179854162839.2673541.10552810299164101740@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rxe_mcast_add() and rxe_mcast_del() allocate a 6-byte stack buffer
ll_addr[ETH_ALEN], populate it with ipv6_eth_mc_map(), and pass it to
dev_mc_add() or dev_mc_del().

However, dev_mc_add() and dev_mc_del() read ndev->addr_len bytes from
the supplied address buffer. When an rxe device is bound to a non-Ethernet
net_device whose hardware address length exceeds ETH_ALEN (for example
ip6tnl0 with addr_len == 16), dev_mc_add() and dev_mc_del() read past the
end of ll_addr on the kernel stack and copy those bytes into the device's
multicast list.

Fix this without taking global rtnl_lock():
- Size ll_addr to MAX_ADDR_LEN and zero-initialize it (matching
  igmp6_group_added()), so dev_mc_add()/dev_mc_del() can never read
  uninitialized or out-of-bounds stack bytes.
- Check READ_ONCE(ndev->addr_len) != ETH_ALEN before calling
  ipv6_eth_mc_map() and dev_mc_add()/dev_mc_del(), returning -EOPNOTSUPP.
- Refuse NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound net_device
  (such as tun/tap via TUNSETLINK) cannot change its link type and
  addr_len while attached to an rxe device.

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
attaching a multicast group on an rxe device bound to ip6tnl0 and
observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
Changes in v3:
- Drop rtnl_lock() from rxe_mcast_add()/rxe_mcast_del() to avoid global
  rtnl_mutex contention from ib_uverbs_attach_mcast() (Sashiko AI review).
- Use zero-initialized ll_addr[MAX_ADDR_LEN] = {} alongside
  READ_ONCE(ndev->addr_len) != ETH_ALEN, keeping NETDEV_PRE_TYPE_CHANGE
  rejection in rxe_notify().
- Link to v2: https://lore.kernel.org/linux-rdma/tencent_47230F33FF6FCDF6AA54307E21996B91C805@qq.com/

Changes in v2:
- Reject NETDEV_PRE_TYPE_CHANGE in rxe_notify() so a bound netdev cannot
  change addr_len after rxe_mcast_add() succeeds.
- Link to v1: https://lore.kernel.org/linux-rdma/tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com/

Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 drivers/infiniband/sw/rxe/rxe_mcast.c | 14 ++++++++++++--
 drivers/infiniband/sw/rxe/rxe_net.c   |  7 ++++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -30,7 +30,7 @@
  */
 static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
 {
-	unsigned char ll_addr[ETH_ALEN];
+	unsigned char ll_addr[MAX_ADDR_LEN] = {};
 	struct net_device *ndev;
 	int ret;
 
@@ -38,6 +38,11 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	if (READ_ONCE(ndev->addr_len) != ETH_ALEN) {
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_add(ndev, ll_addr);
@@ -55,7 +60,7 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
  */
 static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
 {
-	unsigned char ll_addr[ETH_ALEN];
+	unsigned char ll_addr[MAX_ADDR_LEN] = {};
 	struct net_device *ndev;
 	int ret;
 
@@ -63,6 +68,11 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	if (READ_ONCE(ndev->addr_len) != ETH_ALEN) {
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_del(ndev, ll_addr);
diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -771,6 +771,7 @@ static int rxe_notify(struct notifier_block *not_blk,
 {
 	struct net_device *ndev = netdev_notifier_info_to_dev(arg);
 	struct rxe_dev *rxe = rxe_get_dev_from_net(ndev);
+	int ret = NOTIFY_OK;
 
 	if (!rxe)
 		return NOTIFY_OK;
@@ -785,7 +786,11 @@ static int rxe_notify(struct notifier_block *not_blk,
 		ib_unregister_device_queued(&rxe->ib_dev);
 		rxe_net_del(&rxe->ib_dev);
 		break;
+	case NETDEV_PRE_TYPE_CHANGE:
+		/* Refuse underlying device to change its type/addr_len. */
+		ret = NOTIFY_BAD;
+		break;
 	case NETDEV_CHANGEMTU:
 		rxe_dbg_dev(rxe, "%s changed mtu to %d\n", ndev->name, ndev->mtu);
 		rxe_set_mtu(rxe, ndev->mtu);
 		break;
@@ -805,7 +810,7 @@ static int rxe_notify(struct notifier_block *not_blk,
 	}
 
 	ib_device_put(&rxe->ib_dev);
-	return NOTIFY_OK;
+	return ret;
 }
 
 static struct notifier_block rxe_net_notifier = {
-- 
2.47.0

