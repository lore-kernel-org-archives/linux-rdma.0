Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798289787;
	b=LKlabdlfb1Kn/sFpffg3o+HfmPfSAHQ6ybxrLP245d5RAFmi0nHy3ulJ1j8B42FizmdK
	 H2oZd4eLn0aPo8ouWySZVfdK6l9UqDhjHVX2HHw8HxjgcpsV9+8HbvGtndSZLPhKYLSFJ
	 I0nqp8IZvvAKD+lKh2nix0VBJ+V85pWFowSCWHzlC7BuBiX7MPwQetc6+YdCGxCO26AhV
	 ZHQ2IYLkELPV+GJXNcxuraSC3XHvxhsGywxzD55N1BHNGMIqWNDttAnAenQAYNH1g+3MB
	 hpJs+CUarNsGracEa2u0nVZBuSiUzAsX9LGw+MuMftZIgA11LOAstSRjh5LxpT6KMbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9O5L/uzXNiMn0OAqQRzGepKoYWvvRBLHJma4qL8x0aU=;
	b=En69ux+N58R5racebVy02wCP0070DlbbEIIhTSQXUHrnM3JV+s+pNnHSe+QyRrxEmTGa
	 0sZWPuZdm7HpBimIu/JEe3dlalewZc0p6IBZVXCVgG6YFPnb1XI4XkAlozt9bhQAd7EnC
	 QNAGRWoaaU4Fy575B2XC70j3kXXc4E1xpQ8gj8odkvWsEmXtBBAaPzkvlMQU6WKSdrVDA
	 YEEToOaMDvOg6PtLPk7uQnXyETyB7kSDG9TaCRPyMIevX+gYUExaa48MOJQGa6YFNqFsM
	 9EhgL0T6j9dyktlgxoo012R4fx01pF9R2QGdV9V3MDCAbJk0mZoyieiPPxwMRMmU/Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZdxHIa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDEB606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 12:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZdxHIa1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798289786;
	b=VSiQWVwVOy0jk0lFfuqsX7WnSR+6uB/dh639KS0/kxXC8JPqH2VFn0+weQmX/bp0f8pC
	 zdBx6h7Q9D4oeH9xQmJkDM7ov7p1z2Xtxfm+4HJR0qHCrkz4Gawwow9emP6iPTUSMNgQp
	 n9iiS0+k38i70jXPb3FfOihIa/KE3agkC1LXox98ncJ7pNlMDTJvPRb39jJP7hVvc/2aF
	 LHAOJxIQVXGLtaZx6cDqq8ySWu7EJf3FPxIwN0LFAjFahcWSo6Z8ReIgEAxmsN1DpTsc5
	 tX5ywYBGemcYcNRsxrNzwubRY+vSWOJbBcqEbdDeOxE+43lmr+lVHgBJZBcTSxIw4FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289786;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9O5L/uzXNiMn0OAqQRzGepKoYWvvRBLHJma4qL8x0aU=;
	b=uhF9UeialvQdWrg5C4n7uf2mqqLvty3oLxHCnugwDGrWwygzjDR9OVwjYxM/bbQvGKLC
	 TUqRGrQGEDvaD4W1TT5FsJaFVh4do4vqZtm+BPytm7+aKQ+ZleVBoHpJrQ+CMihKlirf5
	 NpUZ9w5ileoCJVPkRASjuPf35Kgsw+YpbHyp2GHbSrk+iN3h6NjdEEG50KCpUGGp9DI08
	 ki6/6b4l3xN8rBpHLsWo6A4H+MbaDhhXdYoGMyvVDWqqRRV8JzR4ljywgFodL7W71MMd7
	 p5U6I0yWHbI3y77IQ2JO3XCd77a2lpJ/zi48O6ty9NqaFSKpRXEYb2txlk5pQ0TlO+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04EB21F000DA;
	Sat, 26 Dec 2026 12:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289786;
	bh=9O5L/uzXNiMn0OAqQRzGepKoYWvvRBLHJma4qL8x0aU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LZdxHIa1y1FbXlWP7JHaSPRdvQgQgFBgk42fj+lHZ1/ZIulwYy5cbLKAe44QNplM7
	 gmDGHR6Nl283OqOU1tiMLhzx8EmxHwALTD1m3uDeuHq7VS2s0DiIJgEc+NjnO+ukX5
	 VPRoIIHOPCRW7u4mWUu1ieJRXzp7rX/kkQhPAbtgommxFPoE695vRoWKa02ixmuhCP
	 focPjLamxbNlDATE/Jd6T85zTmvyDL9vLEycjFmW4W6YvCFkyjQL4Yr7oyDmNbuSoM
	 TIyZw8cU3OOL8Jj90UFIvQRlI3Je2PIf2nOOeFs3g3CQYaVOICXziEK5f/k3BXSmII
	 pwvopBp3NiWOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8226357CB7;
	Sat, 26 Dec 2026 12:56:25 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Date: Sat, 26 Dec 2026 14:56:07 +0200
Subject: [PATCH v3 1/2] RDMA/rxe: Respect WC statuses when flushing SEND
 WQEs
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
Message-Id: <20261226-b4-rxe-send-queue-errors-v3-1-9ea40b0f9b97@tasoulas.net>
References: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
In-Reply-To: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5095;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=CIfVzlq0apWX0s2p+zmgeUz5tSccrh8tH0Yty9R71Lg=;
 b=owEBbQGS/pANAwAKARVCOlepmNphAcsmYgBrL7l3NXJXBAnI/kLPQ7K++iBcm8pMX7l4HL6v7
 QCikv1Ul92JATMEAAEKAB0WIQR8geq5m2E+AMjp+NsVQjpXqZjaYQUCay+5dwAKCRAVQjpXqZja
 YYTECAC7FhpR7WThC3oiO2BYm4+pft7Pkp/2a8/K11WNiQZvdtjkir2hQ9yM+EUFGOf+xKp8YIK
 w4GRarrq/bv1r4iEYEACSFV6MVUZDgdfHD5j5GzMV5iMkPaVtzc7O9hQVAbDvTv4yZUNekqgSAQ
 m1A9bb7+mDq/Hs7G3YTrEX3Fze4/0Q91NEh4k4+S0GQg2aOZ9VM9//3dN/xPDcBF31Dvn7RiQ4w
 8FvlCpac/eULFmxopN0j4jrRYWOS2GeUtV2ptpceZmpfRHhqpNudK15mO2n8UV6fkuEXnjkt6x6
 TR2E2r3gFUmydgyWr39WoYiPXLpIuYxE8IIws79ecvYCkZJc
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net
Content-Transfer-Encoding: 7bit

From: Vangelis Tasoulas <vangelis@tasoulas.net>

flush_send_wqe() completes every SEND WQE it drains with
IB_WC_WR_FLUSH_ERR, including the WQE the error actually occurred
in. By the time the flush runs, rxe_requester() has already
given that WQE its own status but the flush overwrites it.

The IBTA spec requires the work request in which a send-queue error
occurred to be completed with that error, and all other uncompleted
work requests on the Send Queue to flush with IB_WC_WR_FLUSH_ERR
(IBTA spec 11.6.2, C10-142, Table 95). Keep the status of the first
WQE in flush order in the error state, and flush the rest.

The "rest" includes WQEs posted before the failing one that still
wait for an ACK, so flush errors can precede the status of the
failing WQE. That is still the order the spec asks for: C9-209
requires the requester to stop transmission and hold the error
until any previous incomplete WQEs are completed. It does not
require them to complete successfully, and the flush runs in
posting order.

Tested on the head of this patch series: a verbs test that posts
a single-packet SEND WQE without a RECV posted (remains
outstanding on RNR retries while the requester prefetches the next
WQE), then posts a bad LKEY SEND WQE, followed by a third SEND WQE.
The test now sees the bad LKEY WQE complete with the expected
IB_WC_LOC_PROT_ERR status, and the QP moves to the error state
and stops transmission (C9-209). All other WQEs before and after
the errored WQE complete in posted order with IB_WC_WR_FLUSH_ERR
status.

Fixes: 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state")
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

---
Changes in v3:
- Read wqe->status with READ_ONCE().
- Explain in the code comment and in the commit message why WQEs
  posted before the failing one are flushed as well (C9-209,
  Table 95).
- Described in the commit message the extended verbs test I ran
  to verify the code works as intended.

Changes in v2:
- Keep only the first errored WQE's status by adding a
  seen_error latch; all other uncompleted WQEs flush.
- Read wqe->state with smp_load_acquire()
- Read wqe->status once in wqe_status.
- Fix the code comment to reflect the changes.
- Add 'Fixes: 98e891b5e4d9' in the commit message.

v2: https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net/
v1: https://lore.kernel.org/linux-rdma/20261219190033.1659786-2-vangelis@tasoulas.net/
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 41 +++++++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 2021e7301c8a..6213c500a6cf 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -623,8 +623,9 @@ static void drain_resp_pkts(struct rxe_qp *qp)
 	}
 }
 
-/* complete send wqe with flush error */
-static int flush_send_wqe(struct rxe_qp *qp, struct rxe_send_wqe *wqe)
+/* complete a send wqe during the QP error flush with the given status */
+static int flush_send_wqe(struct rxe_qp *qp, struct rxe_send_wqe *wqe,
+			  enum ib_wc_status status)
 {
 	struct rxe_cqe cqe = {};
 	struct ib_wc *wc = &cqe.ibwc;
@@ -633,11 +634,11 @@ static int flush_send_wqe(struct rxe_qp *qp, struct rxe_send_wqe *wqe)
 
 	if (qp->is_user) {
 		uwc->wr_id = wqe->wr.wr_id;
-		uwc->status = IB_WC_WR_FLUSH_ERR;
+		uwc->status = status;
 		uwc->qp_num = qp->ibqp.qp_num;
 	} else {
 		wc->wr_id = wqe->wr.wr_id;
-		wc->status = IB_WC_WR_FLUSH_ERR;
+		wc->status = status;
 		wc->qp = &qp->ibqp;
 	}
 
@@ -657,6 +658,8 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
 	struct rxe_send_wqe *wqe;
 	struct rxe_queue *q = qp->sq.queue;
 	int err;
+	bool seen_error = false;
+	u32 state;
 
 	/* send queue never got created. nothing to do. */
 	if (!qp->sq.queue)
@@ -664,7 +667,35 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
 
 	while ((wqe = queue_head(q, q->type))) {
 		if (notify) {
-			err = flush_send_wqe(qp, wqe);
+			enum ib_wc_status status = IB_WC_WR_FLUSH_ERR;
+
+			/* The requester publishes the status before
+			 * releasing the state in
+			 * rxe_req_writeback_wqe(); acquiring on the
+			 * state makes that status visible here.
+			 */
+			state = smp_load_acquire(&wqe->state);
+
+			/* The first WQE in flush order in the error
+			 * state keeps the status the requester
+			 * assigned it; all other uncompleted WQEs
+			 * flush with IB_WC_WR_FLUSH_ERR (IBTA spec
+			 * C10-142, Table 95). This includes earlier
+			 * WQEs waiting for an ACK: they only have
+			 * to complete in-order and before the
+			 * errored WQE (C9-209).
+			 */
+			if (!seen_error && state == wqe_state_error) {
+				enum ib_wc_status wqe_status =
+					READ_ONCE(wqe->status);
+
+				if (wqe_status != IB_WC_SUCCESS) {
+					status = wqe_status;
+					seen_error = true;
+				}
+			}
+
+			err = flush_send_wqe(qp, wqe, status);
 			if (err)
 				notify = 0;
 		}

-- 
2.43.0


