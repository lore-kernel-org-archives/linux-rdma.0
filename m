Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512671;
	b=JnG+K5O2IlKc3b6Z2lZlklm2EcwfM+c0bZOZUDrJyVQcf6FwN0gQelCrYuoW6d78BtiM
	 s8OLMfc380Z8Wn35GqgMdPoDbId4AiHWLAx2dOVUaTVx7wJk/KpIlbr4wI57srjz4mYcF
	 KIhGVDBHswAQtijxrKdDMrg1sEsKTZILDx6+LHxZTYUMSluj3suLXhL+oRt62DDUtfa6p
	 4mtRaoz7R7P4xfpsRDeIXmruetMCa/rBfD1p2WK0/GkMw6484W63onfAALJwiZ7UByU1u
	 NjRuDRoExi4ArAkqquZJYexWosMDlnzDqdLGa5u8qI0BwRsWbxGanUFOEm7D+uo7stA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqbTvrjlWfEXirU9eAWdwe4aFe7IB1Bkd4wwCILkNP0=;
	b=L8fvz8YU1NVrlU3LqJyhWFiaLg7mQ0tnq7/xq9vdwE6mQfi30neV9nMi7XVTbob0zh1U
	 gjLyZuNQlkWqM1tJ6jhq5xN49RrNpaS22IRI5ibC7hDijpmSEs9ReVjH5NymBks0Px4rY
	 WDaqYj8HrG0YV9fx+ILq7g5VmeMbdKO5ZIROMoQUWmZLc0b/odXKJuYA9UJc9PV1yMeLM
	 WAyeTYnpCHnOlt6/hsmCbpQwNOBBRS3IOpmKTfXGDXV7CDdXUBSJmM5KtxEfcDo3FVMb4
	 8fSYin6L8vRrRzvKrnc3daSI+KWqIlWlRd5Y+cukuISCYveHcTtOAtXsmwpwytGUNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwd+3beS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140FE606A323
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 13:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwd+3beS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB821F00936;
	Thu, 17 Dec 2026 13:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512670;
	bh=gqbTvrjlWfEXirU9eAWdwe4aFe7IB1Bkd4wwCILkNP0=;
	h=From:To:Cc:Subject:Date;
	b=Bwd+3beSt3ljLYCYR7ansfV4WsocjGEst5h9fCI0urfMBNiFXuNG9aEhHQDR3cmqH
	 1alN9zLx5mU6NiYZLVQKhceXlRV3N/nXXSjI/oBDU8wJb/uw+HRp42KJm9Q0MkhcsT
	 3Gk41nOiQTd/d3EISnCntPe2JDVa7d4zVBhhrQXPaRuKhTFXkhFbgGYgENeusub8/x
	 wYy8r7EWuNBoHpc2FuF4sNH4WY82BDC2hjl3gT9FO95G65AQCc+BSzNWpgy9KlBkSO
	 f+NgJ4h3e9UfTqK4gz6gAlVEQm8ZjMbmhusoFhA56ljxQH9J3Dd9Ub5ehBxPcmzCJ5
	 OnRQoK8yRZnSg==
From: Sasha Levin <sashal@kernel.org>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/irdma: Fix ABBA deadlock between qos_mutex and ws_mutex on TC change
Date: Thu, 17 Dec 2026 08:04:29 -0500
Message-ID: <20261217130429.2741904-1-sashal@kernel.org>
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

On E810 (GEN_2), a DCB traffic class change can deadlock against a QP
being destroyed, or against a RoCE QP whose address vector is being
set, when both involve the same user priority.

After the TC change, irdma_sc_suspend_resume_qps() walks the QP list of
each user priority with that priority's qos_mutex held and calls
irdma_ws_add() for every QP, which takes dev->ws_mutex.
irdma_ws_remove(), called from irdma_free_qp_rsrc() and from
irdma_modify_qp_roce(), takes ws_mutex and then the same qos_mutex in
irdma_tc_in_use(). A destroy that takes ws_mutex while the resume walk
holds qos_mutex blocks on qos_mutex, and the walk's next irdma_ws_add()
blocks on ws_mutex. The QP destroy hangs, and so does the TC change
event, which ice delivers with RTNL held, plus its tc_mutex when the
change comes through dcbnl, so network configuration on the host stops
as well.

A TC change comes from the administrator through dcbnl or the ethtool
LLDP agent flag, or from a software LLDP agent applying the link
partner's DCBX settings. Any user allowed to use the RDMA device can
create, connect and destroy QPs.

Take ws_mutex around the resume walk, before the qos_mutexes as
irdma_ws_remove() does, and have the walk call __irdma_ws_add(), which
is irdma_ws_add() without the locking. ws_mutex is then always taken
before qos_mutex. The walk still checks the work scheduler node for
each QP and keeps its error handling.

Found with slockdep.

Fixes: 3ae331c75128 ("RDMA/irdma: Add QoS definitions")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/irdma/ctrl.c |  6 ++++--
 drivers/infiniband/hw/irdma/ws.c   | 21 ++++++++++++++++++---
 drivers/infiniband/hw/irdma/ws.h   |  1 +
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/ctrl.c b/drivers/infiniband/hw/irdma/ctrl.c
index ef8627f070ce7..5e1074292b39f 100644
--- a/drivers/infiniband/hw/irdma/ctrl.c
+++ b/drivers/infiniband/hw/irdma/ctrl.c
@@ -42,6 +42,7 @@ struct irdma_sc_qp *irdma_get_qp_from_list(struct list_head *head,
  */
 void irdma_sc_suspend_resume_qps(struct irdma_sc_vsi *vsi, u8 op)
 {
+	bool ws_tree = vsi->dev->hw_attrs.uk_attrs.hw_rev == IRDMA_GEN_2;
 	struct irdma_sc_qp *qp = NULL;
 	u8 i;
 
@@ -50,7 +51,7 @@ void irdma_sc_suspend_resume_qps(struct irdma_sc_vsi *vsi, u8 op)
 		qp = irdma_get_qp_from_list(&vsi->qos[i].qplist, qp);
 		while (qp) {
 			if (op == IRDMA_OP_RESUME) {
-				if (!qp->dev->ws_add(vsi, i)) {
+				if (!ws_tree || !__irdma_ws_add(vsi, i)) {
 					qp->qs_handle =
 						vsi->qos[qp->user_pri].qs_handle;
 					irdma_cqp_qp_suspend_resume(qp, op);
@@ -121,7 +122,8 @@ void irdma_change_l2params(struct irdma_sc_vsi *vsi,
 
 	vsi->tc_change_pending = false;
 	irdma_set_qos_info(vsi, l2params);
-	irdma_sc_suspend_resume_qps(vsi, IRDMA_OP_RESUME);
+	scoped_guard(mutex, &vsi->dev->ws_mutex)
+		irdma_sc_suspend_resume_qps(vsi, IRDMA_OP_RESUME);
 }
 
 /**
diff --git a/drivers/infiniband/hw/irdma/ws.c b/drivers/infiniband/hw/irdma/ws.c
index 542bc0b1bb03c..84afd431898fb 100644
--- a/drivers/infiniband/hw/irdma/ws.c
+++ b/drivers/infiniband/hw/irdma/ws.c
@@ -229,11 +229,11 @@ static void irdma_remove_leaf(struct irdma_sc_vsi *vsi, u8 user_pri)
 }
 
 /**
- * irdma_ws_add - Build work scheduler tree, set RDMA qs_handle
+ * __irdma_ws_add - Build work scheduler tree, set RDMA qs_handle
  * @vsi: vsi pointer
  * @user_pri: user priority
  */
-int irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri)
+int __irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri)
 {
 	struct irdma_ws_node *ws_tree_root;
 	struct irdma_ws_node *vsi_node;
@@ -242,7 +242,7 @@ int irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri)
 	int ret = 0;
 	int i;
 
-	mutex_lock(&vsi->dev->ws_mutex);
+	lockdep_assert_held(&vsi->dev->ws_mutex);
 	if (vsi->tc_change_pending) {
 		ret = -EBUSY;
 		goto exit;
@@ -372,7 +372,22 @@ int irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri)
 	}
 
 exit:
+	return ret;
+}
+
+/**
+ * irdma_ws_add - Build work scheduler tree, set RDMA qs_handle
+ * @vsi: vsi pointer
+ * @user_pri: user priority
+ */
+int irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri)
+{
+	int ret;
+
+	mutex_lock(&vsi->dev->ws_mutex);
+	ret = __irdma_ws_add(vsi, user_pri);
 	mutex_unlock(&vsi->dev->ws_mutex);
+
 	return ret;
 }
 
diff --git a/drivers/infiniband/hw/irdma/ws.h b/drivers/infiniband/hw/irdma/ws.h
index 45490031a3891..0f88d20303c0d 100644
--- a/drivers/infiniband/hw/irdma/ws.h
+++ b/drivers/infiniband/hw/irdma/ws.h
@@ -34,6 +34,7 @@ struct irdma_ws_node {
 };
 
 struct irdma_sc_vsi;
+int __irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri);
 int irdma_ws_add(struct irdma_sc_vsi *vsi, u8 user_pri);
 void irdma_ws_remove(struct irdma_sc_vsi *vsi, u8 user_pri);
 void irdma_ws_reset(struct irdma_sc_vsi *vsi);
-- 
2.53.0

