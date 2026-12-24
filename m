Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135418;
	b=yaQM8j4iAhsuFrdQ7N7zwGFROoiGL+HfYpdnwFPrnGGaE8kwf8Jji/d46MG4mWKa2DF9
	 4jDi57a4fF+fs4odb+NvWKxxpW7Wvb6TzeouWmmxA3Pvp6U7sSOWLgHS1Gq38uPuqFlLz
	 eSlygn9hNk6tg/mAlFQKl7nXqgWJMbX697kB585Kinw3UgyntjsBvE3HinhLPFgcV69qZ
	 sJEPM/DE495lSSwXqMBtIzaLDZC5nzHsRPLDUcXV8c5a1TQWyMyUucbhBNEFLAsyK3NdH
	 85LL58WU6zdz7oRVjcNlAYFg+vZveHYGmoUIqNBxuD2GBkDiJCF9t248Kb1lnqxwNPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cYUYIpwnMgpckn/+lvzC0FOvYQ0YL5RHoChBqpKtMSw=;
	b=EneX7LZnILQpTJMqOZ5pL6evStMEFglsJ+9bWvzo/6m6hBnNWbMeTYRFrwucICvHhy6h
	 2NXzDLSTRoQNOGsG3nIkT4Hv9zDDvdqMN8ESi2AMPkVScBaGFBggSCBAqGLkalvYNIdvC
	 IQxuupUe4WxEhJ46sQt3eGz/XVO7fPdajKLmGGASiVdQqMWDUX2fIBvbNE7NZ+w0+XfD4
	 KqldZbpnyMp9lIUkEyY8r4FesDQVCtVCPI6+kJABj5iDTF/VhxnPV1qSdD/64qxrokyIi
	 B07uI2JelYppMPNJhn09AMrLGKnQnX7QRTvMNtGU0zBtPr7DDmHzdhPKDcuoOa9prSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSpL5ZeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F186606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSpL5ZeS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798135418;
	b=1yK+tMmOI9AaBBBZ/Ud/fYGiZ4OBCcKPB9u1qtUifuJ6p6xYou0ql6ztqrPkqZGReraj
	 S0WDkRmsiJpc43mTP6gnh9vb5OKY5lhos54IMw5h76DHPDViLCgoNgKoPrYpwFQjvBj1l
	 fXvW80Sa5SDEtkYTIq7Dwqiv9LIiA+nSXis/ecV29YxlyCzw/9qPjVxo0n8axh38yVDCG
	 XBaVMTf7qpkrK6jbDvgzXHj9XYRlgLDsuCSuSs4JYwknPVxFzi7VbeuWG0GwZUmEJJmr1
	 ZYmVhwCwLq90Rc+Kx7GzVLPkZEBJa+cWamuK0rp3WiuftgFbYeRxX0b5EpFoJ6+TIGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135418;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cYUYIpwnMgpckn/+lvzC0FOvYQ0YL5RHoChBqpKtMSw=;
	b=cF289XQNql+sqrc28PWCASsY/8eCSG7vE0hGxjTochYAQB4tKtSMN8Kl+yVBRu5QD9zz
	 yhTKLEnHDEZ3meaYaiifBj8ijZtfZyCDGPDTagKjLUiyYA5rg6evRlUNsdWcdJwQx2t1W
	 FC91ghQsHX2kXlmMyI+FLxe0GNo7RGoDSfD8WxNahY4KWQLzbGUqfQIDNJZhVLQGLzSpZ
	 VyvaNqOG1yigjLjchrF0vbDkWAMww+INr2b2SvwB5UGCvEJyKAiC98TrxabRfuZ9LR5yE
	 7ZeYMxJdJClijJaNjF/kTifeoHmPn6wH4TbEbTjb8wZ3P3lcr9+19gyCwKXm+LRnPWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C9081F000DA;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135418;
	bh=cYUYIpwnMgpckn/+lvzC0FOvYQ0YL5RHoChBqpKtMSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DSpL5ZeSAIosr286Ylsf7ujp6d9xGF+BOBTrKR19yx0vu4me4H5zGX9gr9RjEFN2h
	 x9JR4BWIE6Ptb7cvy6Kx6IzKre6O5GW1u7ZDruS8t2D5Po8QNHqdV555lwVmpbMHWI
	 RSEAvNQFD20GMOs5IfF4JT2pmd8uSps4edscgpgpxhL2goaqt/UY5z+j53rP7DxdYN
	 AIhrT7WYD2VG5dA82DRD0X8etT9HDxfLyFIh8ykRyhQCjg+vmMuDLd8Y6euuSIb6XS
	 p6Peizs7zustd4y98UC3wLB3pMfCmdXuRN5vJrMLgVwJTKhtm2oX4S7HyotqXatJba
	 ddBx+S/t5bRRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 097F85765E;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Date: Thu, 24 Dec 2026 20:03:14 +0200
Subject: [PATCH v2 1/3] RDMA/rxe: Respect WC statuses when flushing SEND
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
Message-Id: <20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3958;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=cPOdrLCjhTOAwKPfWMsb7eWaPqAMlJBbdle9B1PDqsw=;
 b=owEBbQGS/pANAwAKARVCOlepmNphAcsmYgBrLV52xKQ9y+S0NM+LjhLomdHiBWhbKtVDQDnD5
 fZWt1D9sNqJATMEAAEKAB0WIQR8geq5m2E+AMjp+NsVQjpXqZjaYQUCay1edgAKCRAVQjpXqZja
 YTHSB/97VKWKTQFb7diWImfYWxlaKUBMrFHyoadutsO1NTWDKGzmsK8zOEgzQ5jrIBP/I54tQ9D
 BCMRu1zJNmDub147SFkCb6qM8/YahQU7BN61BTtFqVTC03poZ/Jr/sRxGQhp1ROwhXGFmH+9QEX
 y4oVYO+YFwJTPquyQ6ebCrlWka5/MoTy/QnC/+2UkZzDYMwmaWiPevEiJiOWpkTMVs/yVqL3iWv
 waQKEmT7UviMzQqSeHlt+egho7GO/duTW8d5xVruxkU0hketNRkKStt6F3Jp6hfqmJiBhTm59y5
 4J/Js7qrsDOIH45nwIERtqIoWhTk9+1hvADerylSzKOIohe/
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
(IBTA spec 11.6.2, Table 83, C10-142). Keep the status of the first
WQE in flush order in the error state, and flush the rest.

Tested in this patch series: a verbs test that posts
a failing SEND WQE (bad LKEY) followed by a second good SEND WQE, now
sees the failing WQE complete with the status (IB_WC_LOC_PROT_ERR) the
request path gave it rather than IB_WC_WR_FLUSH_ERR, and the QP moves
to the error state. The second SEND WQE is flushed with the expected
IB_WC_WR_FLUSH_ERR status.

Fixes: 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state")
Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

---
Changes in v2:
- Keep only the first errored WQE's status by adding a
  seen_error latch; all other uncompleted WQEs flush.
- Read wqe->state with smp_load_acquire()
- Read wqe->status once in wqe_status.
- Fix the code comment to reflect the changes.
- Add 'Fixes: 98e891b5e4d9' in the commit message.

v1: https://lore.kernel.org/linux-rdma/20261219190033.1659786-2-vangelis@tasoulas.net/
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 37 +++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 2021e7301c8a..2477159179e8 100644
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
@@ -664,7 +667,31 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
 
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
+			/* The first wqe in flush order in the error
+			 * state keeps the status the requester
+			 * assigned it; all other uncompleted wqes
+			 * flush with IB_WC_WR_FLUSH_ERR (IBTA spec
+			 * 11.6.2, Table 83).
+			 */
+			if (!seen_error && state == wqe_state_error) {
+				enum ib_wc_status wqe_status = wqe->status;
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


