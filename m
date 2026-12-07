Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622526;
	b=qMBAAPOkfWWw+1Lb8Qrs2AZ+emPZwMxFDYKYWmNCSaDqkCMDvwS9YfiQbcey2c+tJJce
	 GAjr3FBzGxJw+2J8fWMQXrjjWVIclaJXNQPAS8ZcwO4Mo8TS72/z+WSDmuFfvxGxrgNCD
	 DO8pm7eHBy5c2OOueDO1HTPcdnlz1hbNKAG7zFd/1wCEqXPB0jj/cwimyQxOBL4vnPO0w
	 iYjJ6NfAkZbiqLlQV9SVlJMFtLlQDdTKVZb+H/6jz8JHz5ud4FSrMRYTkhn4BjDdqoV1v
	 BTpQhLuS7dr619d0b1NkMQUv5KzoJzntFKU7lBoOWngaVIKT2xOwka+Wo6KU/dlkttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622526;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=j0+TwDGWTb3ywMo6/MhLYCkQ9kum9qYK3XXXlHz49GA=;
	b=C9+BA9SPPkK7a+WhREeROnnTde53psRj80rqYBOd+c2PEmP4odDuSGEoDc0RU5m0+wkg
	 zwSw3xBUzTG+3ao3TnQOFMc73Kpc8w7BtNhxJuEGdXNhsXTPscx6DD66mVKldUzGsU+bU
	 ka0GP65ZUjjcNFP0CXrhxbqY1uICWR7f+MQ3tudbbUqpE4NlHx4xn3szUsatO4STkxb3H
	 sde5KYmctoTe1bUUp6ojVeHz6ORo+Py7CrWgpT+2EYKfUwTsgLIDcpEgwOdMnhY2QC5YX
	 PqB7IF5sPxYMJtjXtGb4dRI+yuvaKcQZXxLC4MjK5xjamo0Xo+lrFVK7pCjdkODMKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=m0ivYsdg;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A634606A31D;
	Mon,  7 Dec 2026 05:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A634606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=m0ivYsdg
Received: from kali.mshome.net (unknown [4.213.232.16])
	by linux.microsoft.com (Postfix) with ESMTPSA id 27CD320B7179;
	Sun,  6 Dec 2026 21:48:38 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 27CD320B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796622523;
	bh=j0+TwDGWTb3ywMo6/MhLYCkQ9kum9qYK3XXXlHz49GA=;
	h=From:To:Subject:Date:From;
	b=m0ivYsdg6NLpTNXJkTtONw8Sl0DDqalzX0YbBbsttPpJ3kRZAz/NCXow7nhNch2yB
	 6OX4Sua1xpQc6C4tvcUtC4xGMSVo0PtsB9+BpFmqkXmEQ6HLKYeeBD/WPpIWiQwQKS
	 MuUfw5QXzHqvXxyzArh2ptvdlssFQTCMTeBsQ2R8=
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
Subject: [PATCH net-next v2] net: mana: Add CQE polling as first level TX timeout recovery
Date: Sun,  6 Dec 2026 23:48:20 -0600
Message-ID: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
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
unnecessary for transient stall scenarios where the TX completions are
already in the TX CQ and only the notification for that CQ did not reach
the driver, for example, because the CQ was not re-armed.

Implement a graduated recovery approach: on a queue's first TX timeout
(or when its previous timeout was more than 2 * watchdog_timeo ago, 30
seconds for MANA), schedule NAPI on the stalled queue's TX CQ. This
triggers mana_poll_tx_cq() through the normal NAPI path, processing any
pending completions and recovering the queue without a queue reset.
This polling drains TX CQ once, but does not recover lost MSI-X
on parent EQ.

If any subsequent TX timeout fires on the queue within 2 * watchdog_timeo
of the previous one, or in case multiple queues are stalled, escalate to
existing port-level detach/attach reset as the CQE poll did not recover
the queue.

Add a tx_timeout_cqe_poll ethtool counter for the number of CQ polls.

Co-developed-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
Signed-off-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
Signed-off-by: Sahil Chandna <sahilchandna@linux.microsoft.com>
---
Changes in v2:
- Track last_tx_timeout per queue and use 2 * watchdog_timeo instead of
  2 minutes.
- Escalate to port reset when multiple TX queues are stalled.
- Clarify commit message on per-CQ notification vs lost EQ MSI-X.

v1: https://lore.kernel.org/all/20261112105752.978446-1-sahilchandna@linux.microsoft.com/

 drivers/net/ethernet/microsoft/mana/mana_en.c | 60 +++++++++++++++++--
 .../ethernet/microsoft/mana/mana_ethtool.c    |  2 +
 include/net/mana/mana.h                       |  2 +
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..7c08a49ae9f4 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -959,11 +959,37 @@ static int mana_change_mtu(struct net_device *ndev, int new_mtu)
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
+		if (!netif_xmit_stopped(nq) ||
+		    !time_after(jiffies, READ_ONCE(nq->trans_start) +
+					 netdev->watchdog_timeo))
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
+	struct mana_tx_qp *tx_qp;
+	unsigned long last;

 	/* Debug knob for bringup/qualification: when set, log the timeout and
 	 * skip the reset so the failing state is preserved for telemetry.
@@ -980,11 +1006,37 @@ static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
 	if (test_bit(GC_IN_SERVICE, &gc->flags))
 		return;

-	/* Note: If there are pending queue reset work for this port(apc),
-	 * subsequent request queued up from here are ignored. This is because
-	 * we are using the same work instance per port(apc).
+	if (!apc->port_is_up)
+		return;
+
+	tx_qp = apc->tx_qp[txqueue];
+	last = READ_ONCE(tx_qp->txq.last_tx_timeout);
+	WRITE_ONCE(tx_qp->txq.last_tx_timeout, jiffies);
+
+	/* If more than one queue is stalled or if particular queue has been
+	 * stalled again in less than 2 * timeout, progress to port level
+	 * reset recovery.
+	 */
+	if (mana_tx_multi_queue_stalled(netdev) ||
+	    (last && time_before_eq(jiffies, last +
+	     2 * netdev->watchdog_timeo))) {
+		/* Note: If there are pending queue reset work for this
+		 * port(apc), subsequent request queued up from here are
+		 * ignored. This is because we are using the same work
+		 * instance per port(apc).
+		 */
+		queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
+		return;
+	}
+
+	/* First time timeout, or the previous one was 2 * timeout ago: try
+	 * to recover by polling the TX CQ for completions before escalating to
+	 * a port level reset.
 	 */
-	queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
+	apc->eth_stats.tx_timeout_cqe_poll++;
+	netdev_info(netdev,
+		    "TX timeout on queue %u: polling TX CQ\n", txqueue);
+	napi_schedule(&tx_qp->tx_cq.napi);
 }

 static int mana_shaper_set(struct net_shaper_binding *binding,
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
index 84afc4199e87..2e72cfc3ff8a 100644
--- a/include/net/mana/mana.h
+++ b/include/net/mana/mana.h
@@ -148,6 +148,7 @@ struct mana_txq {
 	bool napi_initialized;

 	struct mana_stats_tx stats;
+	unsigned long last_tx_timeout;
 };

 /* skb data and frags dma mappings */
@@ -452,6 +453,7 @@ struct mana_tx_qp {
 struct mana_ethtool_stats {
 	u64 stop_queue;
 	u64 wake_queue;
+	u64 tx_timeout_cqe_poll;
 	u64 tx_cqe_err;
 	u64 tx_cqe_unknown_type;
 	u64 tx_linear_pkt_cnt;
--
2.53.0

