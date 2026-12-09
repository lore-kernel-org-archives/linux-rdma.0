Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800302;
	b=udl72TFTYkv4PPrBB7w1DnIRYS41iVfU6ob+jRwUdr/aOfcxLkadC3924ezl9+XuCmgy
	 95mg3fu9YQ9vjQ7JYfg5ajMc1RcmZaQmKOT44/wqyoTmvj4EgE8RUOusA2xFnjbPRgq65
	 vFhP2CMJ6UQkyu2AQmeH+of7GDHTD62LIOVjahSFDZQYcAIJhq7kktE42Qa7pUpXO0/kK
	 SNZwTG0hj+BJqd8GpBqCtt7Q08mPCXs/ffq8h776yWkzB6rwXPHLaS+TmCqsaLso0gRfX
	 F2sC6h4rhZXSnt1dUij2P40L5S/QaqNGDKNeYpnsqfgkWGfr+w9+WXw7RKOcIyRw3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800302;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=o9dnsGzyqXf1OAy0HvuSwfeFNdCHOHMnp0D3YWrkIx8=;
	b=4RswDnqY3tkqSzac9KaEydK3wAZPOJK1r84AJhp1u3OikXe0VDJYiEbpU+TMkj7cXFnn
	 SsHiViDdzjReqxsW+tjjg57MkjtVyxrEOR67FA1IL0p/uBxWCzuoutAnBkkWUxkTVqZOp
	 nIh47jlIWri1ytvKBFK1j3RSeQA4oRydzSVZNoCrxM/N9FPqJ+pK6I0Wuq5EvCtNaIj2n
	 1F6wCFht6900syowonJIUafXpYCcuJgVkvJFVgm+6SSh/goY4vfiObYQTVC0ouE5FslDb
	 4fJmnX8TqASBBiLv+gA9R5M3eevD+S3PB0lrHSjsfH5jvwgspXjzxYxM67ZhXXH2cUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IpXPKFqF;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BEE9606A31D;
	Wed,  9 Dec 2026 07:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IpXPKFqF
Received: from kali.mshome.net (unknown [4.213.232.21])
	by linux.microsoft.com (Postfix) with ESMTPSA id 2134820B7168;
	Tue,  8 Dec 2026 23:11:33 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2134820B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796800298;
	bh=o9dnsGzyqXf1OAy0HvuSwfeFNdCHOHMnp0D3YWrkIx8=;
	h=From:To:Subject:Date:From;
	b=IpXPKFqFwdgYVAHwFe5LbjPH7qYVzZo0Z7f+ZJKFNCt/mk1xbScessn/0lRlUJ0Zn
	 lVBzkf7ncLjGi60zSQvGnNFl7YV1gkF12gvLaODH3nfYZLoUSRFCQwPjAdansKlWr8
	 m2sze0EykVOE04jqfxJ7uug/tunWthalNCTDXmpY=
From: Sahil Chandna <sahilchandna@linux.microsoft.com>
To: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	kotaranov@microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	gargaditya@linux.microsoft.com,
	mawasthi@linux.microsoft.com,
	leitao@debian.org,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next v3] net: mana: Add CQE polling as first level TX timeout recovery
Date: Wed,  9 Dec 2026 01:11:15 -0600
Message-ID: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
X-Mailer: git-send-email 2.53.0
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

The current mana_tx_timeout() handler unconditionally schedules a full
port queue reset (detach/attach) whenever the TX watchdog fires. This is
unnecessary for transient stall scenarios which can occur when the TX
completions are already in the TX CQ and only the notification for that
CQ did not reach the driver, for example because the CQ was not
re-armed.

Implement a graduated recovery approach: on a queue's first TX timeout
(or when its previous timeout was more than 2 * watchdog_timeo ago, 30
seconds for MANA), schedule NAPI on the stalled queue's TX CQ. This
triggers mana_poll_tx_cq() through the normal NAPI path, processing any
pending completions and recovering the queue without a queue reset.
However, the polling drains TX CQ once but does not recover lost MSI-X
on parent EQ.

If any subsequent TX timeout fires on the queue within 2 * watchdog_timeo
of the previous one, or in case multiple queues are stalled, or without any
new TX CQ interrupt since the last timeout, escalate to existing port-level
detach/attach reset, as the CQE poll did not recover the queue.

Add a tx_timeout_cqe_poll ethtool counter for the number of CQ polls.

Co-developed-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
Signed-off-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
Signed-off-by: Sahil Chandna <sahilchandna@linux.microsoft.com>
---
Changes in v3:
- Add smp_mb() before reading nq->trans_start in
  mana_tx_multi_queue_stalled()
- Guard against txqueue >= apc->num_queues in mana_tx_timeout()
- Track tx_cq.dim_event_ctr across timeouts to escalate to port reset
  if no EQ interrupt arrived since the previous timeout

v2: https://lore.kernel.org/r/20261207054831.3262209-1-sahilchandna@linux.microsoft.com

Changes in v2:
- Track last_tx_timeout per queue and use 2 * watchdog_timeo instead of
  2 minutes.
- Escalate to port reset when multiple TX queues are stalled.
- Clarify commit message on per-CQ notification vs lost EQ MSI-X.

v1: https://lore.kernel.org/all/20261112105752.978446-1-sahilchandna@linux.microsoft.com/

 drivers/net/ethernet/microsoft/mana/mana_en.c | 79 ++++++++++++++++++-
 .../ethernet/microsoft/mana/mana_ethtool.c    |  2 +
 include/net/mana/mana.h                       |  3 +
 3 files changed, 81 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..0775c4a87fc8 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -959,11 +959,45 @@ static int mana_change_mtu(struct net_device *ndev, int new_mtu)
 	return err;
 }

+static bool mana_tx_multi_queue_stalled(struct net_device *netdev)
+{
+	struct mana_port_context *apc = netdev_priv(netdev);
+	bool queue_stalled = false;
+	struct netdev_queue *nq;
+	unsigned int i;
+
+	for (i = 0; i < apc->num_queues; i++) {
+		nq = netdev_get_tx_queue(netdev, i);
+
+		if (!netif_xmit_stopped(nq))
+			continue;
+
+		/* Paired with WRITE_ONCE() + smp_mb...() in
+		 * netdev_tx_sent_queue() and netif_tx_stop_queue().
+		 */
+		smp_mb();
+
+		if (!time_after(jiffies, READ_ONCE(nq->trans_start) +
+				netdev->watchdog_timeo))
+			continue;
+
+		if (queue_stalled)
+			return true;
+
+		queue_stalled = true;
+	}
+
+	return false;
+}
+
 static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
 {
 	struct mana_port_context *apc = netdev_priv(netdev);
 	struct mana_context *ac = apc->ac;
 	struct gdma_context *gc = ac->gdma_dev->gdma_context;
+	u16 last_dim_event_ctr, dim_event_ctr;
+	struct mana_tx_qp *tx_qp;
+	unsigned long last;

 	/* Debug knob for bringup/qualification: when set, log the timeout and
 	 * skip the reset so the failing state is preserved for telemetry.
@@ -980,9 +1014,48 @@ static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
 	if (test_bit(GC_IN_SERVICE, &gc->flags))
 		return;

-	/* Note: If there are pending queue reset work for this port(apc),
-	 * subsequent request queued up from here are ignored. This is because
-	 * we are using the same work instance per port(apc).
+	if (!apc->port_is_up || txqueue >= apc->num_queues)
+		return;
+
+	tx_qp = apc->tx_qp[txqueue];
+	last = READ_ONCE(tx_qp->txq.last_tx_timeout);
+	last_dim_event_ctr = READ_ONCE(tx_qp->txq.last_timeout_dim_cnt);
+	dim_event_ctr = READ_ONCE(tx_qp->tx_cq.dim_event_ctr);
+	WRITE_ONCE(tx_qp->txq.last_tx_timeout, jiffies);
+	WRITE_ONCE(tx_qp->txq.last_timeout_dim_cnt, dim_event_ctr);
+
+	/* If more than one queue is stalled or if particular queue has been
+	 * stalled again within 2 * timeout, progress to port level
+	 * reset recovery.
+	 */
+	if (mana_tx_multi_queue_stalled(netdev) ||
+	    (last && time_before_eq(jiffies, last +
+	     2 * netdev->watchdog_timeo)))
+		goto reset;
+
+	/* dim_event_ctr is only incremented from the EQ interrupt path
+	 *  and not by the napi_schedule() below. If it has not moved since
+	 *  the previous timeout on this queue, no interrupt arrived for this
+	 *  CQ even after the previous CQ poll re-armed it, e.g. because the
+	 *  parent EQ lost its MSI-X. Polling the CQ again will not help.
+	 */
+	if (last && last_dim_event_ctr == dim_event_ctr)
+		goto reset;
+
+	/* Try to recover by polling the TX CQ for completions before
+	 * escalating to a port level reset.
+	 */
+	apc->eth_stats.tx_timeout_cqe_poll++;
+	netdev_info(netdev,
+		    "TX timeout on queue %u: polling TX CQ\n", txqueue);
+	napi_schedule(&tx_qp->tx_cq.napi);
+	return;
+
+reset:
+	/* Note: If there are pending queue reset work for this
+	 * port(apc), subsequent request queued up from here are
+	 * ignored. This is because we are using the same work
+	 * instance per port(apc).
 	 */
 	queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
 }
diff --git a/drivers/net/ethernet/microsoft/mana/mana_ethtool.c b/drivers/net/ethernet/microsoft/mana/mana_ethtool.c
index 96aabf7a8f08..5de2f2ae3969 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_ethtool.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_ethtool.c
@@ -22,6 +22,8 @@ static const struct mana_stats_desc mana_eth_stats[] = {
 				       tx_linear_pkt_cnt)},
 	{"rx_cqe_unknown_type", offsetof(struct mana_ethtool_stats,
 					rx_cqe_unknown_type)},
+	{"tx_timeout_cqe_poll", offsetof(struct mana_ethtool_stats,
+					tx_timeout_cqe_poll)},
 };

 static const struct mana_stats_desc mana_hc_stats[] = {
diff --git a/include/net/mana/mana.h b/include/net/mana/mana.h
index 84afc4199e87..420424a69d5d 100644
--- a/include/net/mana/mana.h
+++ b/include/net/mana/mana.h
@@ -148,6 +148,8 @@ struct mana_txq {
 	bool napi_initialized;

 	struct mana_stats_tx stats;
+	unsigned long last_tx_timeout;
+	u16 last_timeout_dim_cnt;
 };

 /* skb data and frags dma mappings */
@@ -452,6 +454,7 @@ struct mana_tx_qp {
 struct mana_ethtool_stats {
 	u64 stop_queue;
 	u64 wake_queue;
+	u64 tx_timeout_cqe_poll;
 	u64 tx_cqe_err;
 	u64 tx_cqe_unknown_type;
 	u64 tx_linear_pkt_cnt;
--
2.53.0

