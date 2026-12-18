Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602152;
	b=3qGd/ZPe/t35Pp/qJhdTeZdRFGauLSSqSyJ3Ei1rXgbOcOxPnFknqjkbERgvUf/CmYNV
	 3804+0PS49KETRqeSAYOQ06kPyMVz1YOnrgJ/q5RuPpnJXwz4SthKXHGGUhllSfdP3Cu3
	 tT7Ke4/jgowNtioNe45FatVjWFSr5Wtdi5+jsM6NGCuMJT4BKe8RrzisKTcgPJCJzB/v2
	 MOh1m79tdM7kSd5L85GX9YvQAdaxSYqbmZ9pPnurdU2o8TWlhOC2i0zme/0FdD/x5unzb
	 v/wY2L3N7K4eQnvkT5B0Mz8bI3goUXr2KjBQzrIfQ4L0Cg7yvewSgdZrh4awNSPditA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602152;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oCILTt/O5UO69fXNybCx+dg3UBXNeU3IFta3QSoD50E=;
	b=fGz9WhcqCPUbUQxvPfekxfsq1zuSVrBi/qcrBCQ6S1+FEQxrViUtfa2m0afkzjN6tYbS
	 REfhlvdezw3sVVaY3/+UWzQC7nEmHXlNpdSbVBf/eGDtY7WZnBd68OB0hX/kjUyjxCjKy
	 TxiXlzOjVaoFBeugXvTJqSEg9V6wkOBFXVVhqIF8Byit67AXCJMQr7Z/V3jngRtUSUzct
	 3COWXS3HILzLNcv0TJuicCk7Imv0PEtNZn+N6T6CaPHH+a7aOtPm5eLPW5ZSF4GMjU5wB
	 AUq0/LyhKNxCCAjFDwy5jBWf6LENQ8VcRAHTApb+txDD9K1HagiFEnF7f6VD/1SLs0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E469606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 13:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E469606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from t7qa4.blr.asicdesigners.com (t7qa4.blr.asicdesigners.com [10.193.80.218])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIDtXim010919;
	Fri, 18 Dec 2026 05:55:34 -0800
From: Showrya M N <showrya@chelsio.com>
To: jgg@ziepe.ca, leon@kernel.org, linux-rdma@vger.kernel.org
Cc: bharat@chelsio.com, showrya@chelsio.com,
        Anumula Murali Mohan Reddy <anumula@chelsio.com>
Subject: [PATCH] RDMA/cxgb4: Fix use-after-free of ep via iw_cm_id->provider_data
Date: Fri, 18 Dec 2026 19:23:24 +0530
Message-ID: <20261218135324.6286-1-showrya@chelsio.com>
X-Mailer: git-send-email 2.52.0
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

From: Anumula Murali Mohan Reddy <anumula@chelsio.com>

Dumping cm_ids with "rdma res show cm_id" can crash in
c4iw_fill_res_cm_id_entry():

 BUG: unable to handle page fault for address: 00007ffc37c14f4c
 #PF: supervisor read access in kernel mode
 #PF: error_code(0x0000) - not-present page
 Oops: 0000 [#1] PREEMPT SMP PTI
 RIP: 0010:__mutex_lock.constprop.0+0x209/0x6a0
 Call Trace:
  c4iw_fill_res_cm_id_entry+0x94/0x280 [iw_cxgb4]
  res_get_common_dumpit+0x2ca/0x4a0 [ib_core]
  netlink_dump+0x19f/0x3d0
  netlink_recvmsg+0x1cf/0x290

iw_cxgb4 stores the ep in iw_cm_id->provider_data and never clears it,
but the iw_cm_id outlives the ep: after the connection is closed or a
connect request is rejected, it stays until the ULP destroys the cm_id.
A dump in that window uses the freed ep. Above, its memory had been
reused and mutex_lock() faulted on a garbage owner pointer.

Clear provider_data before the ep is released: in deref_cm_id(), and in
c4iw_accept_cr() and c4iw_reject_cr(), which drop the ep reference taken
for the connect request upcall without calling deref_cm_id().

The dump runs in parallel with the CM, so it can still read
provider_data just before it is cleared and use the ep after the last
c4iw_put_ep() frees it. To close that race, free the ep with kfree_rcu()
and, in the dump, read provider_data and take an ep reference with
kref_get_unless_zero() under rcu_read_lock(). An ep that is being freed
has a zero refcount and is skipped; otherwise the reference keeps it
alive while it is copied. provider_data is now cleared and read
concurrently, so use WRITE_ONCE() and READ_ONCE().

Fixes: 116aeb887371 ("iw_cxgb4: provide detailed provider-specific CM_ID information")
Signed-off-by: Anumula Murali Mohan Reddy <anumula@chelsio.com>
Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Showrya M N <showrya@chelsio.com>
---
 drivers/infiniband/hw/cxgb4/cm.c       | 11 ++++++++++-
 drivers/infiniband/hw/cxgb4/iw_cxgb4.h |  1 +
 drivers/infiniband/hw/cxgb4/restrack.c | 24 +++++++++++++++++++++---
 3 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/cxgb4/cm.c b/drivers/infiniband/hw/cxgb4/cm.c
index a6f520f49d59..8bad18a9f71c 100644
--- a/drivers/infiniband/hw/cxgb4/cm.c
+++ b/drivers/infiniband/hw/cxgb4/cm.c
@@ -149,6 +149,11 @@ static DEFINE_SPINLOCK(timeout_lock);
 
 static void deref_cm_id(struct c4iw_ep_common *epc)
 {
+	/*
+	 * Hide the ep from c4iw_fill_res_cm_id_entry(). Do it before
+	 * rem_ref(), which may free the cm_id.
+	 */
+	WRITE_ONCE(epc->cm_id->provider_data, NULL);
 	epc->cm_id->rem_ref(epc->cm_id);
 	epc->cm_id = NULL;
 	set_bit(CM_ID_DEREFED, &epc->history);
@@ -411,7 +416,8 @@ void _c4iw_free_ep(struct kref *kref)
 	if (!skb_queue_empty(&ep->com.ep_skb_list))
 		skb_queue_purge(&ep->com.ep_skb_list);
 	c4iw_put_wr_wait(ep->com.wr_waitp);
-	kfree(ep);
+	/* c4iw_fill_res_cm_id_entry() may still read the kref under RCU */
+	kfree_rcu(ep, com.rcu);
 }
 
 static void release_ep_resources(struct c4iw_ep *ep)
@@ -3101,6 +3107,7 @@ int c4iw_reject_cr(struct iw_cm_id *cm_id, const void *pdata, u8 pdata_len)
 	mutex_lock(&ep->com.mutex);
 	if (ep->com.state != MPA_REQ_RCVD) {
 		mutex_unlock(&ep->com.mutex);
+		WRITE_ONCE(cm_id->provider_data, NULL);
 		c4iw_put_ep(&ep->com);
 		return -ECONNRESET;
 	}
@@ -3113,6 +3120,7 @@ int c4iw_reject_cr(struct iw_cm_id *cm_id, const void *pdata, u8 pdata_len)
 
 	stop_ep_timer(ep);
 	c4iw_ep_disconnect(ep, abort != 0, GFP_KERNEL);
+	WRITE_ONCE(cm_id->provider_data, NULL);
 	c4iw_put_ep(&ep->com);
 	return 0;
 }
@@ -3228,6 +3236,7 @@ int c4iw_accept_cr(struct iw_cm_id *cm_id, struct iw_cm_conn_param *conn_param)
 	mutex_unlock(&ep->com.mutex);
 	if (abort)
 		c4iw_ep_disconnect(ep, 1, GFP_KERNEL);
+	WRITE_ONCE(cm_id->provider_data, NULL);
 	c4iw_put_ep(&ep->com);
 	return err;
 }
diff --git a/drivers/infiniband/hw/cxgb4/iw_cxgb4.h b/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
index e17c1252536b..6dd38934a326 100644
--- a/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
+++ b/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
@@ -887,6 +887,7 @@ struct c4iw_ep_common {
 	struct c4iw_wr_wait *wr_waitp;
 	unsigned long flags;
 	unsigned long history;
+	struct rcu_head rcu;
 };
 
 struct c4iw_listen_ep {
diff --git a/drivers/infiniband/hw/cxgb4/restrack.c b/drivers/infiniband/hw/cxgb4/restrack.c
index 4f45d961d913..a5d6f4f6e5cd 100644
--- a/drivers/infiniband/hw/cxgb4/restrack.c
+++ b/drivers/infiniband/hw/cxgb4/restrack.c
@@ -206,12 +206,25 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
 	iw_cm_id = rdma_iw_cm_id(cm_id);
 	if (!iw_cm_id)
 		return 0;
-	epcp = (struct c4iw_ep_common *)iw_cm_id->provider_data;
-	if (!epcp)
+
+	/*
+	 * The ep may be freed concurrently: provider_data is cleared before
+	 * the ep is released and the ep is freed via kfree_rcu(), so only
+	 * use it if a reference can be taken under RCU.
+	 */
+	rcu_read_lock();
+	epcp = READ_ONCE(iw_cm_id->provider_data);
+	if (!epcp || !kref_get_unless_zero(&epcp->kref)) {
+		rcu_read_unlock();
 		return 0;
+	}
+	rcu_read_unlock();
+
 	uep = kzalloc_obj(*uep);
-	if (!uep)
+	if (!uep) {
+		c4iw_put_ep(epcp);
 		return 0;
+	}
 
 	table_attr = nla_nest_start_noflag(msg, RDMA_NLDEV_ATTR_DRIVER);
 	if (!table_attr)
@@ -222,11 +235,13 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
 	if (epcp->state == LISTEN) {
 		uep->lep = *(struct c4iw_listen_ep *)epcp;
 		mutex_unlock(&epcp->mutex);
+		c4iw_put_ep(epcp);
 		listen_ep = &uep->lep;
 		epcp = &listen_ep->com;
 	} else {
 		uep->ep = *(struct c4iw_ep *)epcp;
 		mutex_unlock(&epcp->mutex);
+		c4iw_put_ep(epcp);
 		ep = &uep->ep;
 		epcp = &ep->com;
 	}
@@ -263,8 +278,11 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
 
 err_cancel_table:
 	nla_nest_cancel(msg, table_attr);
+	kfree(uep);
+	return -EMSGSIZE;
 err_free_uep:
 	kfree(uep);
+	c4iw_put_ep(epcp);
 	return -EMSGSIZE;
 }
 
-- 
2.52.0

