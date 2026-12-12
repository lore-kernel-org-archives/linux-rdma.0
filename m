Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037706;
	b=f5FNgzWTDLN29J1Q7kcM+6izu9QI84FbJrb2JJN8GP/X2gjhcmbLGvU0r2Gfr45v+Dht
	 7b+KxjJEiCi2p/4aZLS8qNrEcsAchsznU0+wWuPFKFRgmuHrPG1p//4EVf61hFIcvg7M5
	 rauB7AdNxdWODnAHgjdYKWimCu0M7D/btErP3gNihal/eIdAPSXyYRliIBOHNeP+R2aQo
	 bA7qC80G6Af3FYL/3KEbm6TYzjd103tK3Va/Q9PdOxbTQ17i7ndD8Bz5/KJi5c7T2v/N7
	 fTgt5+M0VBRmsfjMucNkPx7RRxIajxTajZYi3zXVlyos440RwvQDjp0Sxg01dThUiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4zJVnZrocPcbz/XC+pOFe/8Ax6bJ9/CFiaV4B0KfNI=;
	b=TrPVKmMvuZbxygk18TaXnJtsZKg6et0Yig3EfXvKXXmJC4IO12VDCggy6evMdoSQJg1n
	 5Rhez+3Wmlm2+tLZGTiTb3LyBSwUgMI9m+OXd7VvY0T7+3MlWROj4TThlNNvvECyqsDw0
	 Q5jyF2guB/fqTVrHmlWHSkUd1/ABHv97f30a83q1G5kli5c1J0iI95MnH/BZRMPA5jb7K
	 qz9eeXTHuGHJvtRxqgnzmZl/3RAZszUDI77hpDqmnbXTVmUKvqS7rmU/CnTZSuOWdrVto
	 tvya86lP0WidL1YjrIsXmYvDWyvldf1uVNlybW1goYRfpqqu2Yaq/aLeLVBnLZWdGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLWBGBoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F1A606A31A;
	Sat, 12 Dec 2026 01:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLWBGBoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9021C1F01562;
	Sat, 12 Dec 2026 01:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037705;
	bh=c4zJVnZrocPcbz/XC+pOFe/8Ax6bJ9/CFiaV4B0KfNI=;
	h=From:To:Cc:Subject:Date;
	b=PLWBGBoVhmuQkSIuNE/b5b1biK/O7hOhIsF0DO2WePgST+iatWxZcJxenPyIl5fp+
	 WDIvM21IvgaxQre9IA59Xtc4h+66wBehrt6uiT5tgs7g0IJ3xoK7UWgN5/UMrbw5q8
	 7/aCIpi5xTVlaualPhFBS6JmeVJZE/euWbJz2EHZJbHoakxa/poCyotHY7EyTBFCM4
	 eOuCOtdMSi0BgI4v4RG5u1jJVGwn0Ac4HXukbi/N9uKB+Ymw72qHY4OkfVllFMwZ80
	 rXfFkiztGvK0bIFfhlkvGOx1NnJMXtLKIopWeQNWheo1IjL8ZYfqVd48XNQDyvpFWN
	 zbXvrtKqYGIBA==
From: Hamza Mahfooz <hamza@kernel.org>
To: netdev@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Hu <weh@microsoft.com>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	linux-hyperv@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Hamza Mahfooz <hamza@kernel.org>,
	stable@vger.kernel.org,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: [PATCH net v2] net: mana: use software GSO for skbs that the hardware can't segment
Date: Fri, 11 Dec 2026 20:08:07 -0500
Message-ID: <20261212010807.1539551-1-hamza@kernel.org>
X-Mailer: git-send-email 2.43.7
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

__mana_start_xmit() hands every GSO skb to the hardware, but there are
two kinds of GSO skb that it can't offload correctly:

- An skb with a gso_size larger than the hardware's maximum payload
  size. The hardware treats a WQE with an MSS of 0, or greater than
  its 9K jumbo frame limit, as malformed and stops the SQ. The MSS
  field is also only 14 bits wide, so a gso_size of 16384 is sent as
  an MSS of 0.

- An skb that isn't IPv4 or IPv6 (according to skb->protocol), i.e. one
  with an in-band VLAN tag or with an 802.1ad tag, which
  validate_xmit_vlan() pushes into the packet because the driver only
  offloads 802.1Q tag insertion. The xmit path treats anything that
  isn't IPv4 as IPv6, so for an IPv4 packet it zeroes the IP ID and
  computes the pseudo-header checksum from the wrong bytes, and in
  either case it tells the hardware that the packet is neither IPv4
  nor IPv6. The hardware drops the packet and reports
  CQE_TX_INVALID_OOB.

Clear the GSO features for these skbs in mana_features_check(), so
that the stack segments them in software. The MTU never exceeds the
hardware limit, so it works as the gso_size limit, and skbs from the
local stack never have a gso_size above it. Since validate_xmit_vlan()
runs after ndo_features_check(), do the same for any skb with a tag
that the device can't insert.

For skbs that aren't IPv4 or IPv6, also clear the checksum offload
features, since __mana_start_xmit() can't offload their checksums
either, and falls back to skb_checksum_help().

mana_features_check() is only built when MAX_SKB_FRAGS is large enough
for an skb to exceed the SGE limit, so build it unconditionally. Also
make it call vlan_features_check(), since netif_skb_features() only
calls dflt_features_check() for drivers without ndo_features_check().

Advertise this change to the PF with the new driver capability flag
GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION.

Cc: stable@vger.kernel.org
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@kernel.org/
Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Fixes: b803d1fded40 ("net: mana: Add support for vlan tagging")
Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
---
v2:
 - Also clear the checksum offload features for skbs that aren't IPv4 or
   IPv6. (Sashiko)
 - Treat any skb with a tag that the device can't insert as neither IPv4
   nor IPv6, instead of relying on skb->vlan_proto. (Sashiko)

I was able to reproduce the issue on a Standard_E372is_v7 VM (VF
attached) where symptoms range from stopping the SQ to dropping packets.
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 27 +++++++++++++++----
 include/net/mana/gdma.h                       |  8 +++++-
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a8..4c61b89b258ad 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -597,11 +597,11 @@ netdev_tx_t mana_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 	return __mana_start_xmit(skb, ndev, false);
 }
 
-#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 static netdev_features_t mana_features_check(struct sk_buff *skb,
 					     struct net_device *ndev,
 					     netdev_features_t features)
 {
+#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 	if (skb_shinfo(skb)->nr_frags + 2 > MAX_TX_WQE_SGL_ENTRIES) {
 		/* Exceeds HW SGE limit.
 		 * GSO case:
@@ -612,10 +612,29 @@ static netdev_features_t mana_features_check(struct sk_buff *skb,
 		 */
 		features &= ~NETIF_F_GSO_MASK;
 	}
-	return features;
-}
 #endif
 
+	/* The HW stops the SQ if the MSS is larger than its maximum payload
+	 * size. The MTU never exceeds that.
+	 */
+	if (skb_is_gso(skb) &&
+	    skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
+		features &= ~NETIF_F_GSO_MASK;
+
+	/* __mana_start_xmit() can only offload checksums and segmentation
+	 * for IPv4 and IPv6 skbs. That rules out an skb with a tag that the
+	 * device can't insert, which validate_xmit_vlan() pushes into the
+	 * packet after this.
+	 */
+	if ((skb_vlan_tag_present(skb) &&
+	     !vlan_hw_offload_capable(features, skb->vlan_proto)) ||
+	    (skb->protocol != htons(ETH_P_IP) &&
+	     skb->protocol != htons(ETH_P_IPV6)))
+		features &= ~(NETIF_F_CSUM_MASK | NETIF_F_GSO_MASK);
+
+	return vlan_features_check(skb, features);
+}
+
 static void mana_get_stats64(struct net_device *ndev,
 			     struct rtnl_link_stats64 *st)
 {
@@ -1063,9 +1082,7 @@ static const struct net_device_ops mana_devops = {
 	.ndo_open		= mana_open,
 	.ndo_stop		= mana_close,
 	.ndo_select_queue	= mana_select_queue,
-#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 	.ndo_features_check	= mana_features_check,
-#endif
 	.ndo_start_xmit		= mana_start_xmit,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_get_stats64	= mana_get_stats64,
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index 6191ddddc27f9..665401ee7e1e5 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -779,6 +779,11 @@ enum {
 /* Enforce min 1 usec, 1 frames for Interrupt Moderation */
 #define GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE BIT_ULL(33)
 
+/* Driver never posts an LSO WQE with an MSS of 0 or above the MTU, or for a
+ * packet that isn't IPv4/IPv6; it segments those skbs in software instead.
+ */
+#define GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION BIT_ULL(36)
+
 /* Capabilities in the PCI-only group below rely on dynamic MSI-X allocation
  * and on the servicing and reset paths reached through
  * mana_schedule_serv_work(). Transports that provide neither leave
@@ -805,7 +810,8 @@ enum {
 	 GDMA_DRV_CAP_FLAG_1_DYN_INTERRUPT_MODERATION | \
 	 GDMA_DRV_CAP_FLAG_1_NON_CONTIGUOUS_BUFFERS | \
 	 GDMA_DRV_CAP_FLAG_1_THROTTLED_EVENT_QUEUE | \
-	 GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE)
+	 GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE | \
+	 GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION)
 
 #define GDMA_DRV_CAP_FLAGS2 0
 
-- 
2.56.1

