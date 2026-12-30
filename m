Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641929;
	b=5MG2jJOsOYgoSGUeNRYXACd8EbFqtHgoYxl1PUotxANC2RegnwSl58JdhwZgbQucQP4h
	 j43hNhq7LcHANlGODpUkhNYaJQtweM/TBM7/LYLaJPzK4vLnwJ6IqQYsD5TwvS+fLPqS6
	 5UBYdsjCiQeNH4HjjuqTUkzswAxckSVVNgC0bZq5nNWIkLrb1HFkyslGSP+hGgvuA6cAH
	 q90ejYNdZc4OyWOWJqDqyoDq+NmkMwfz3qJG3KvnntJHTJGL4piwYHQ/ocLmgSKO6eMSC
	 GQmr2iCMbgwyqKHcZveFoYgxyYod4IQwJU0U/MfpBRIBhf+bkP6BURIkzMzSlAFLWBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641929;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nBMHWwDNl72imN2CLeTmLnCJNuKnuqChAsiwgeDz6RQ=;
	b=E0kqu3x9awu8ToRDgzF56mKw+G5B4dC71J/L8htIHyuxwHV/yZ5wHy8LkFxfTfStayEL
	 XmppIv/IO2fdRoeYCZF/a7umCN+kvheB50C6nEY+dE8WiRL1YJVI4K4+tzi/S7aHAZKwP
	 GI9qaqoF6mhh+aUgin4+1lvcW5mxr3IBa6K30oF/uPJgkk1bt2W2woj2F5dojwUUne0XL
	 MMxiKVDK/axWycwAvW1SMV/MGpDnQmPS1rTE4rGU4g2nOLvIgIoG1FPkZwVRwxo3jv2eN
	 3Fmmi+ImWEpEOkxPrJMTxNJf0+nTa+XTRItc4b1+k8z0tdsVAuKuTY6kNK4EyAXvcFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgAmsnfD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B181E606A68C
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgAmsnfD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798641929;
	b=uiGY6vKtFxjzDMe0AMkdTC5DgRfGFZQAzANuCyQ59Bxl6mSUWjThpZZl8WyqbAxq+qcu
	 Idr8ckgYdn8KApMAsMS9pPpVtcRl08AbVorYIswRMNVGmQRgzpvF5W2kqvADcOLi4bWBg
	 ZfdW56Jf4ykH0VINYyHE61xEldB1ROFB3AApphhG6Z2QG8ZKujN33IPQGNBmPmrHj9jOI
	 /sEV1i+Du/qZuYUA/P4b/5iak6O/ywD0wJmuw+ytYd1qNVTJl9NVO/LE8REm9L9f61sok
	 rxWcSepzgO/9/61bdzCFv72QtcI5ZLFNHlVbdNE0WTHq8beUr3FfFlIa86ip0GVXAgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798641929;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nBMHWwDNl72imN2CLeTmLnCJNuKnuqChAsiwgeDz6RQ=;
	b=L7PXhW/mylYdnh+xdm2mP3fwDb3wt7Jx3O5uM2itcN6mGRQ/HZ2zpOjsg/rmo2/aljms
	 HEsDkQjOErpl0r1N5NM0IvVOrKGDlPy8hd5LqGnJtSoVmDE/49Fk2wD9GWMrvNzn4LRb5
	 P32rwPRNyAUTsl1r5y1G5PrsWAXXMV2INIDVTfhoRAiTPbvRQ0+54MwzSPzetvVPKgXPe
	 oj94ElaFIYHUQzArAWuoHZGqKCYpScEZFy1mL34mKlML3xHg8/svw0qoitON9b1v+wDUr
	 ROxAXTnRe4vu/RqOXBCIUteHXnYWH6+/wr250Mk70xIKG2Ayt3dWqRXwvT1fJ8nqhZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBFB01F000DB;
	Wed, 30 Dec 2026 14:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641929;
	bh=nBMHWwDNl72imN2CLeTmLnCJNuKnuqChAsiwgeDz6RQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VgAmsnfDWz8ps21nPnzUa9ybJ7ygE2YEyM78P5x1ZhTEkEktg8BTSHUL/BzP+tp9E
	 yTdQLptaouVIw1vIju8K1FD6jp3N9cjQJxQg4dHr6BW02VLHHQIu1KGUJMm3Acc0Tf
	 WcVDSsne0FMjx3KI7mQ9oasU/DCxXwQJSiXoaMG7LQo2kUIQ+w4QPEmIymP/MtFGxX
	 XuzxVbR+Q9nwmhfZyFnIF1MwghPN/2kt/HIIuP3HFXrGYXDqSqlTNTKv+O90VUxNhn
	 lbuzWuO0gkaE3xg13g3e7ZKOzxfb2i+pfJj1awzgexwHFELbYb5ZbLycjy7/pvVXfZ
	 eTY98b7Sycukg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48FBA58B64;
	Wed, 30 Dec 2026 14:45:28 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:45:27 +0200
Subject: [PATCH rdma-next v2] RDMA/siw: Associate QP and CEP under the QP
 state lock in siw_connect
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-siw-cep-v2-1-71bd2b28c509@akamai.com>
X-B4-Tracking: v=1; b=H4sIAAYZNWsC/z2NSQ6CQBBFr0JqbRm6JA268h6GRQ+llIYh3YgYw
 t0FNC5f/vAmiByEI5ySCQIPEqVtFqBdAq4yzY1R/MJAKWlFVGCUFzruMM/t0Ress4MmWNpd4Ku
 M29MFgq8NNjz2UH6j+LR3dv36tJYriX0b3pt1UNvkJzj+BYNChaTJZlbljn16Ng9TG9m7toZyn
 ucPphK1abwAAAA=
X-Change-ID: 20261228-siw-cep-77b9d8e64362
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641926; l=5576;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=5GV6KwnQjDBkNJosYisaz8CGsaVAh5XIJqphBWGJwtg=;
 b=ZIP/hACRJD72kccgt92hB92Po0EYm9AqhLb1zEIM/AizS58ue/A634gMpefqoFA0n1FpJfKrO
 zUreoXKpegzDAzWxW9PrFneRDND/mm67lydubtZemxboD0cD/W9Kiey
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com

From: Arad Cohen <arcohen@akamai.com>

siw_connect() sets qp->cep and drops it on its error path without
qp->state_lock, racing with modify_qp() to ERROR, so the cep reference
can be put twice.

An unprivileged user who controls the TCP peer can hit this by resetting
the connection while another thread moves the QP to ERROR:

  BUG: KASAN: slab-use-after-free in siw_cep_set_inuse+0x2a4/0x310
  Read of size 4 at addr ffff8880027c6028 by task kworker/u16:0/13
  CPU: 3 UID: 0 PID: 13 Comm: kworker/u16:0 Not tainted 7.4.0-next-20261221 #3 PREEMPT(lazy)
  Workqueue: siw_cm_wq siw_cm_work_handler
  Call Trace:
   siw_cep_set_inuse+0x2a4/0x310
   siw_cm_work_handler+0xa3/0x2490
   process_one_work+0x6b2/0x1120
   worker_thread+0x4c7/0xd30
  Freed by task 113:
   kfree+0x1c4/0x390
   siw_connect+0xccc/0x1730
   iw_cm_connect+0x360/0x780
   rdma_connect_locked+0xb92/0x1950
   rdma_connect_ece+0xe7/0x130
   ucma_connect+0x24a/0x310
   ucma_write+0x199/0x2c0

Associate and disassociate the cep under qp->state_lock, and only drop
the reference if qp->cep still points to this cep. siw_qp_cm_drop()
waits for the cep with qp->state_lock held, so on the error path release
the cep before taking that lock.

Also refuse to connect a QP that already has a cep. Otherwise a second
connect replaces qp->cep, the reference of the first cep is lost, and
destroying the QP can wait forever.

Like siw_accept(), also refuse a QP beyond the RTR state. Until now such
a connect was started and failed only when the MPA reply arrived.

Found with an AI-assisted code review. The fix and this
message were written with AI assistance.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Co-developed-by: Shahak Morag <smorag@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM). As uid 1000,
without the patch KASAN reported within the first 1000 attempts in 2 of 2
runs; with v2 there was no report in 2 runs of 40000 attempts each.
With two connects on one QP (run as root), the unpatched kernel hit the
same use-after-free and v1 hung in siw_destroy_qp(), both within 20
attempts; v2 passed 2 runs of 4000 attempts each. The lock order problem
itself was not reproduced.
A reproducer is available to the maintainers on request.

Please take this instead of v1.

siw_connect() and siw_accept() still take qp->state_lock with the cep in
use when they set qp->cep. That is safe, because qp->cep does not point
to this cep yet. But siw_accept() has two similar bugs that this patch
does not fix. If sending the MPA reply fails, it drops qp->cep without
qp->state_lock, so it can race with modify_qp() to ERROR, too. It also
replaces qp->cep if a connect is still pending on the QP. Both were
found by reading the code and not reproduced. I can send a separate
patch for siw_accept().

Changes in v2:
- release the cep before taking qp->state_lock on the error path, to
  keep the lock order of siw_qp_cm_drop() (Sashiko)
- refuse to connect a QP that already has a cep (Sashiko)
- describe the check of the QP state, which v1 already had
- Link to v1: https://patch.msgid.link/20261229-siw-cep-v1-1-262b4b17ced0@akamai.com
---
 drivers/infiniband/sw/siw/siw_cm.c | 39 +++++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw/siw_cm.c
index 0fe1d16f291c..d09079de5a5c 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -1483,16 +1483,23 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	}
 	siw_cep_set_inuse(cep);
 
-	/* Associate QP with CEP */
-	siw_cep_get(cep);
-	qp->cep = cep;
-
 	/* siw_qp_get(qp) already done by QP lookup */
 	cep->qp = qp;
 
 	id->add_ref(id);
 	cep->cm_id = id;
 
+	/* Associate QP with CEP, unless it is already used by another one */
+	down_write(&qp->state_lock);
+	if (qp->attrs.state > SIW_QP_STATE_RTR || qp->cep) {
+		up_write(&qp->state_lock);
+		rv = -EINVAL;
+		goto error;
+	}
+	siw_cep_get(cep);
+	qp->cep = cep;
+	up_write(&qp->state_lock);
+
 	/*
 	 * 4: Allocate a sufficient number of work elements
 	 * to allow concurrent handling of local + peer close
@@ -1578,7 +1585,9 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	siw_dbg(id->device, "failed: %d\n", rv);
 
 	if (cep) {
-		siw_socket_disassoc(s);
+		/* Not yet associated if we failed before siw_cep_socket_assoc(). */
+		if (cep->sock)
+			siw_socket_disassoc(s);
 		sock_release(s);
 
 		cep->qp = NULL;
@@ -1586,12 +1595,24 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 		cep->cm_id = NULL;
 		id->rem_ref(id);
 
-		qp->cep = NULL;
-		siw_cep_put(cep);
-
 		cep->state = SIW_EPSTATE_CLOSED;
 
-		siw_cep_set_free_and_put(cep);
+		/*
+		 * siw_qp_cm_drop() waits for the cep with the state_lock
+		 * held, so release the cep before taking that lock. A
+		 * concurrent QP state change may already have dropped the
+		 * association.
+		 */
+		siw_cep_set_free(cep);
+
+		down_write(&qp->state_lock);
+		if (qp->cep == cep) {
+			qp->cep = NULL;
+			siw_cep_put(cep);
+		}
+		up_write(&qp->state_lock);
+
+		siw_cep_put(cep);
 
 	} else if (s) {
 		sock_release(s);

---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261228-siw-cep-77b9d8e64362

Best regards,
--  
Shahak Morag <smorag@akamai.com>


