Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706869;
	b=u51eb1s5YOU9KrQ/eB7Na0Rqifj+71s/SVisEC1Ztw4QveaYZXAduacfjVuuIvhOKj4m
	 k7sOv6oTPU7X6FxK348+J1czf1ZXXB4Cwho0NIyHUCocomNawjRz2NotP8hLvOKrVWpTN
	 Q4IqYpFOhux+A+AZMZc4e46uV48VrhvlZHRMO+Gioupl8FmNLRgnT79ljEjtmvxPKw6xn
	 JDm9+sxkkcVpYXcnkQdx/YsCSVtGwxfDPr2/uHKPQdYGmSsQBLIQJZiCUuFk0sBny8sWl
	 N6JXLKKo9r4//7uovgMsW8yf1i4WnjJQnM53QP1IYxRBe+ipJHOnBJPL2xCdQVYoMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZCLwaJPEgwakLJUsSG4SYLXZTmHpJXOWuImVCmODhYQ=;
	b=IkGhv7EtePp9E6z7AGraOpqmRprxscrKld2PB03R9oS67Mew4OH0txReeA5G5VFxulbJ
	 4vz9dHLWGFaatBFfaLWdln1dOiO0yfj0FDYeEmWkfZ11BIreIXBKkRuQMFBfzDRuxIWSS
	 pPUmEq0/xgz0lDcgQgRLkrIOCFhnEpZLisE8Xj9+0RRouXMKMFyb2bcxA7fz9lAf/8CcB
	 HOU+yjygU3c5wSn9SB0By5lSoQQeSisVMJDA634j67AwofmSNXZonYOVXYbMyNgL3n8PU
	 vuobzNm6noQXwNGbU0tIt8bVnT9vbNXTsuE4XEAiImg3zoMMAndxiYWkiZAsgNeTt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cB+Yds9B;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221EB606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cB+Yds9B
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so204611f8f.3
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1797706867; x=1798311667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCLwaJPEgwakLJUsSG4SYLXZTmHpJXOWuImVCmODhYQ=;
        b=cB+Yds9BEPNOruaVfrgjitJmbRGHaXDruFkBwuVgnizz5EYPF3JsvsnTcS6XXKwRtx
         b0Gr3AX6Gmdqy37nHZ01IYSnVnCn4LqAqhldNLQp1d46gPYWi+eChEqsGZtlIo+3czTd
         uxlawB7x+XbVt9hmi/l567mqw7Aazwf5POaM+IO7DHRCu/qsf5VbMotoQ53kw4PWfvAT
         xMvRyMEdbpvSeFpzYLL3Zaoxhv5WGWW+Uu9gCn7aeYx2Sc/nd1aUujgRKd6E9H/5NKE+
         335iOakiZPCeEka3NxLeA+fStnzsWVTZWVIEUOJ+8tO46+t+E/MK+NqxHyoy0wvr/fb0
         yKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706867; x=1798311667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCLwaJPEgwakLJUsSG4SYLXZTmHpJXOWuImVCmODhYQ=;
        b=Mn1o6ONRhteYBkvazElBMUcjpsfZuEeSqyax9DlQrnNHSasjYL83haCgHS6/47shC4
         xnrf3PJb82ynQJGXNmo9MIePNQauXj278n0GQ0whG4KVckQTWFvp8YrU5V3uiqcJaavK
         PBUaZr7VG3UFNWvqYigcN+zi2Ywf68eicTJR65zpTFVbGYfpo+uKOI0iOHsPYO+fxwNI
         BVXOLpfl+oFqPB18w2vjqicln5kYILwG56t4JTfEVxp02zUkD45XGekL6TUKs3Vt+wnI
         NbFKAtP+PP2+E2FR3D23Bzp3Hs8iVVRcjZmhjIpmFUT0eSt1DUAoRMVy4cBYVuJA70BJ
         MUow==
X-Gm-Message-State: AB4q+uG4YUW5BNWqQeXkwbXAChsx2Clq2P8QRkXJF0fWstpwgwz8e47i
	fuA3FJRHhWZNqM5BT6HjBWKcnEGfI+l/sFH9K+dD5Elyq0geCWv7YynwttyS57oyauX+1J6MXhR
	YF97mvPCbdc5w
X-Gm-Gg: AZFdTZe8ujiiWGD+kr8dgi3PFiLJJ/j9B5UYlcTKn+YrpfDrSw772djTI/TQMyxmHaY
	qbZymneicNy2AZsuPgrAkHF3Zqdl0QG6C02eWK7/sWW3RGlbwC6ShjniJ212I/vm6X0TutxxQbK
	Wk+2bMH5KaDyV/80+ocLeeTFUnoqjNgndU3pDF4oAJKlDT+QJNqnQjxxA4iEt/Fq3rbitdM6w6w
	1qIpYKNrl81sjLHzQSxcutYKF7cu4WeFhi913i/I9MxtuK7XK04rAB8JzyrXdQSevPIVitp7tHY
	n/F7XGfE4ry3d8NddbbBYLoOuxX+LPqhOBJHUrkdQWgRNCsfnnLzu4kMyT2P/e0s3Ft7qhk4+5E
	ujEXA3zPIQ4Cxi1kgah7dWJeVviJyM0OTLFGn67cIq6nopcdhEemlZosWZyKwlLE2mY4Zz6WbOO
	spm1LMSsTA11TzHuYykpk7VfBOccgD/OQglHk8FWYFYNTNkBQgnk7beS2H8dijT5ovUB5BUSePZ
	XjoxE9c9hKnciTWRmmnrygir+TzTtu8b9dJDE+83Zhczt3xTNR0s9vjpxKf7qAXLZ4ja9So8kJb
	2FWPBkG11+MBaazZ+JnPw7XE8Np5R5u9QyxH5LulJdNbg8S6xVR8Dp0tbLgcPA==
X-Received: by 2002:a05:6000:2ad2:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4eee0f48117mr2713666f8f.18.1797706867560;
        Sat, 19 Dec 2026 11:01:07 -0800 (PST)
Received: from aurora.localdomain ([194.154.40.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4634bsm5881616f8f.19.2026.12.19.11.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:01:06 -0800 (PST)
From: Vangelis Tasoulas <vangelis@tasoulas.net>
To: linux-rdma@vger.kernel.org
Cc: zyjzyj2000@gmail.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	vangelis@tasoulas.net,
	vangelis@meta.com,
	wguay@meta.com,
	dagmoxnes@meta.com
Subject: [PATCH 1/3] RDMA/rxe: Respect WC statuses when flushing SEND WQEs
Date: Sat, 19 Dec 2026 21:00:31 +0200
Message-ID: <20261219190033.1659786-2-vangelis@tasoulas.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219190033.1659786-1-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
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

flush_send_wqe() completes every SEND WQE it drains with
IB_WC_WR_FLUSH_ERR, including the WQE the error actually occurred
in. By the time the flush runs, rxe_requester() has already
given that WQE its own status but the flush overwrites it.

The IBTA spec requires the work request in which a send-queue error
occurred to be completed with that error, and only the requests
behind it to flush with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2,
Table 83, C10-142). Keep the status of the first WQE in flush order
that carries one, and flush the rest.

Tested in this patch series: a verbs test that posts
a failing SEND WQE (bad LKEY) followed by a second good SEND WQE, now
sees the failing WQE complete with the status (IB_WC_LOC_PROT_ERR) the
request path gave it rather than IB_WC_WR_FLUSH_ERR, and the QP moves
to the error state. The second SEND WQE is flushed with the expected
IB_WC_WR_FLUSH_ERR status.

Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 2021e7301c8a..744baa315439 100644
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
 
@@ -664,7 +665,21 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
 
 	while ((wqe = queue_head(q, q->type))) {
 		if (notify) {
-			err = flush_send_wqe(qp, wqe);
+			enum ib_wc_status status = IB_WC_WR_FLUSH_ERR;
+
+			/* The wqe the error occurred in keeps the status
+			 * the requester wrote it; the wqes behind it flush
+			 * with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2, Table 83).
+			 * Only the requester sets wqe_state_error, and only
+			 * after writing the status, so status is trusted
+			 * only when state is wqe_state_error.
+			 */
+			if (wqe->state == wqe_state_error &&
+			    wqe->status != IB_WC_SUCCESS) {
+				status = wqe->status;
+			}
+
+			err = flush_send_wqe(qp, wqe, status);
 			if (err)
 				notify = 0;
 		}
-- 
2.43.0

