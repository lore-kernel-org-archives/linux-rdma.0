Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656615;
	b=aJxmvN76IyQRfFwHbcQGcTYQYlKdTcSDYz6KQ4lmsVl2zOLMyP9frm3CjHbUnb97tb+s
	 ZTw8e2PgbC8eFIIIMtu8Ok+iwOocNwbxXi9n4ObYEK3QYI2T5SZny5k8voBP72nIoh0tT
	 OnHIiIcteI++OKFWtKQPCeWOK2rYCIu1UeegiDtnPHbJ5By4pxm16w0X07L5nygMTA23g
	 Dhst9feHIIFd2AEniuoD6B5lPjpU6CxA+GfTdgGOl0ER3gMA0YEhEcCCy/Kamf/t+w8t9
	 ejjcrFlHYw2b7brCzi0KqUfzM90lxBoIvQ+Ag1vREJj/68iZ6bAdMkau883HUxKJVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656615;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=X2jcDKGZ+p8ghUpC6UOrArNXOZuE7CjI1ni4nsO8V5U=;
	b=VupdWBQbMZiBi4AcmwCebadRXaunResNJ3wnKVDssh70I1n8UyhKCUMqGCkDs98LCSLe
	 ph7KybGdAaVdGVnyzaTd+nEf9jg73/QVb0qJJ9PBtwy/DsUFBDXH/7mk1L6vaRe7JngvT
	 +m/CTV1yxxZlaJ0ye8YoNNIwHHuWNKylvjcM9oHe8kSsG1t8OvuJOIxb88sS4MNLcgEyI
	 9EDn8tXSt0V/7BD/HBVIcyOS3quHsq7dJp/3uKr6XPJHBNlL3SDPL+C+5RcDyMbTWVi3E
	 mnd/NOccKsFJq0/dnyumCIDuEIznwjGQlS/o6P3BGCGtZJMgZiAOvK7Q3fmfYOIjhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=p3e8YEQ7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB730606A697;
	Mon,  7 Dec 2026 15:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB730606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=p3e8YEQ7
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 2CAED20B717A;
	Mon,  7 Dec 2026 07:16:50 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2CAED20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796656611;
	bh=X2jcDKGZ+p8ghUpC6UOrArNXOZuE7CjI1ni4nsO8V5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p3e8YEQ757o/iXCo9+OVd73DTokFX0Xhap4JhoUrPZW4Gsq4B2uBHdivowFocLE8P
	 ZZuxl8fqCIst4GmxGh+e0ZtBBNfnmXLEkClcquHPsk4DqONqoU6drq+t7uDmFaQ9Yh
	 W/5buzUmTiRzHQCQ4rM26aZz7VUB4t6OrdgfRaRI=
From: Wei Hu <weh@linux.microsoft.com>
To: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@google.com,
	andrew+netdev@lunn.ch,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	kees+treewide@kernel.org,
	kees@kernel.org,
	mawasthi@linux.microsoft.com,
	weh@microsoft.com,
	edumazet@kernel.org
Subject: [PATCH net-next v14 1/5] net: mana: validate the HWC doorbell before ringing it
Date: Mon,  7 Dec 2026 15:16:41 +0000
Message-ID: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.1@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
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

From: Long Li <longli@microsoft.com>
Date: Mon, 24 Aug 2026 20:04:01 +0000

The HWC gets its doorbell page from an initialization event. Unlike a
registered device, it uses that page without checking that it fits in
BAR0. The EQ can also try to rearm before a page has been assigned.

Check the page before storing it and skip doorbell writes until a page
is available. Fail setup on a bad page rather than waiting for another
event on an EQ that cannot be rearmed.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 .../net/ethernet/microsoft/mana/gdma_main.c   | 25 +++++++++++++------
 .../net/ethernet/microsoft/mana/hw_channel.c  | 19 ++++++++++++++
 include/net/mana/gdma.h                       |  1 +
 include/net/mana/hw_channel.h                 |  1 +
 4 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index a2e167ef1b5a01ccc5be223eba777464461ae9f3..88280452d6576ed917e0cbcdc766fb23bd0100a1 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -547,13 +547,28 @@ static int mana_gd_disable_queue(struct gdma_queue *queue)
 #define DOORBELL_OFFSET_EQ	0xFF8
 #define DOORBELL_OFFSET_DIM	0x820
 
+bool mana_gd_is_valid_doorbell(struct gdma_context *gc, u32 db_id)
+{
+	if (!gc->db_page_size || gc->db_page_off >= gc->bar0_size)
+		return false;
+
+	/* The page size comes from a 16-bit register field. */
+	return db_id != INVALID_DOORBELL &&
+	       gc->db_page_size * ((u64)db_id + 1) <=
+	       gc->bar0_size - gc->db_page_off;
+}
+
 static void mana_gd_ring_doorbell(struct gdma_context *gc, u32 db_index,
 				  enum gdma_queue_type q_type, u32 qid,
 				  u32 tail_ptr, u8 num_req, u8 client_offset)
 {
-	void __iomem *addr = gc->db_page_base + gc->db_page_size * db_index;
 	union gdma_doorbell_entry e = {};
+	void __iomem *addr;
+
+	if (unlikely(db_index == INVALID_DOORBELL))
+		return;
 
+	addr = gc->db_page_base + gc->db_page_size * db_index;
 	addr += client_offset;
 
 	switch (q_type) {
@@ -1538,13 +1553,7 @@ int mana_gd_register_device(struct gdma_dev *gd)
 		return err ? err : -EPROTO;
 	}
 
-	/* Validate that doorbell page for db_id is within the BAR0 region.
-	 * In mana_gd_ring_doorbell(), the address is calculated as:
-	 *   addr = db_page_base + db_page_size * db_id
-	 *        = (bar0_va + db_page_off) + (db_page_size * db_id)
-	 * So we need: db_page_off + db_page_size * (db_id + 1) <= bar0_size
-	 */
-	if (gc->db_page_off + gc->db_page_size * ((u64)resp.db_id + 1) > gc->bar0_size) {
+	if (!mana_gd_is_valid_doorbell(gc, resp.db_id)) {
 		dev_err(gc->dev, "Doorbell ID %u out of range\n", resp.db_id);
 		return -EPROTO;
 	}
diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index fb9f38f65911ca9e4171f03ff7f9c8f2a40b5b28..130b249318f208ae8369c98facf5113a3743cfd4 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -123,6 +123,15 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 	switch (event->type) {
 	case GDMA_EQE_HWC_INIT_EQ_ID_DB:
 		eq_db.as_uint32 = event->details[0];
+		if (!mana_gd_is_valid_doorbell(gd->gdma_context,
+					       eq_db.doorbell)) {
+			dev_err(hwc->dev, "Invalid HWC doorbell %u\n",
+				eq_db.doorbell);
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+			complete(&hwc->hwc_init_eqe_comp);
+			break;
+		}
+
 		hwc->cq->gdma_eq->id = eq_db.eq_id;
 		gd->doorbell = eq_db.doorbell;
 		break;
@@ -182,6 +191,10 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 		break;
 
 	case GDMA_EQE_HWC_INIT_DONE:
+		if (gd->doorbell == INVALID_DOORBELL) {
+			dev_err(hwc->dev, "Missing HWC doorbell\n");
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+		}
 		complete(&hwc->hwc_init_eqe_comp);
 		break;
 
@@ -676,6 +689,8 @@ static int mana_hwc_establish_channel(struct gdma_context *gc, u16 *q_depth,
 	struct gdma_queue *cq = hwc->cq->gdma_cq;
 	int err;
 
+	gc->hwc.doorbell = INVALID_DOORBELL;
+	WRITE_ONCE(hwc->hwc_init_error, 0);
 	init_completion(&hwc->hwc_init_eqe_comp);
 
 	err = mana_smc_setup_hwc(&gc->shm_channel, false,
@@ -690,6 +705,10 @@ static int mana_hwc_establish_channel(struct gdma_context *gc, u16 *q_depth,
 	if (!wait_for_completion_timeout(&hwc->hwc_init_eqe_comp, 60 * HZ))
 		return -ETIMEDOUT;
 
+	err = READ_ONCE(hwc->hwc_init_error);
+	if (err)
+		return err;
+
 	*q_depth = hwc->hwc_init_q_depth_max;
 	*max_req_msg_size = hwc->hwc_init_max_req_msg_size;
 	*max_resp_msg_size = hwc->hwc_init_max_resp_msg_size;
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index e17219a29fa5ffc813e73a1a5d4f86f6fa6c8503..22cb44c1360e0a2a8d845331fff3947ab3c40e69 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -1183,6 +1183,7 @@ int mana_gd_post_and_ring(struct gdma_queue *queue,
 int mana_gd_alloc_res_map(u32 res_avail, struct gdma_resource *r);
 void mana_gd_free_res_map(struct gdma_resource *r);
 
+bool mana_gd_is_valid_doorbell(struct gdma_context *gc, u32 db_id);
 void mana_gd_wq_ring_doorbell(struct gdma_context *gc,
 			      struct gdma_queue *queue);
 void mana_gd_wq_ring_doorbell_ext(struct gdma_context *gc, struct gdma_queue *queue,
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index 1ab2d66c891e42f3a847e62acf75b69fcf7ffb1e..113b01325137bfbab4a0b4c42f1ee883dbcbedb5 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -186,6 +186,7 @@ struct hw_channel_context {
 	u32 hwc_init_max_req_msg_size;
 	u32 hwc_init_max_resp_msg_size;
 
+	int hwc_init_error;
 	struct completion hwc_init_eqe_comp;
 
 	struct hwc_wq *rxq;
