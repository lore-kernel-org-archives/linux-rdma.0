Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708293;
	b=vHT3KLRzyakP+ebWhHpSX17Eh27ZSOPt3FRoX9LLZiYPu065fo4UeUJ8NPzkvXlS+OpJ
	 e0SeTydNtSeWlv0+TT6yc5+quta+4OR8IWMwEHFJfe5Cs1DyzaSxIlW3fp0T9a4hGgmlh
	 GNjRWb7qe5/RN4ltkV+An/UPihLZkDEkrAyU36YbeN2wCHP/QZ+wyyGSXC91yQ7XPoxea
	 rMNexGuGK54f9hRp/KrUrk8I/8xTP7P4d5w8x3NGxd9dD6n8wdw2IvZC6y2uorRBwDhSM
	 JNkdR1ruDESAtY/7RHbwU32W6jSKMJHsVa+knmjknS2k3EcY02uG5bUh8KYf5xJjTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6U4ZNHAN3dGrcB2eBzv36pvHR4MpEIemhEeUe0ZGlQ=;
	b=jOEllGABGsUVQ4+YwlruoOzaSynIRdWFyA48RRnxtdecg9UVu8dWDT6xA4aFQ8drQV+w
	 hjr6HKG/Top65LYmR0v2LTrkXQsQeW3IPqds9s8kx/0QeNv6Rb8ax2YHjYd3yvJoyOImP
	 WZTfFYrat9N1MCfnLbB5NbH85b4NK/QaG6aYvue2KKpZyH65OzCicvjVqIX6hDqXh3+HS
	 gByWNJ893fjlZkeQljzsSIGb56n7pyi9BVSNgmZoPwRfWBz4Dvf0GIXLuoPJDSqegHycj
	 RiKvdWQjKS4DC6ceh3rVQSqQQ69hHkQacJGQp79yXrzPPttRTwSbKGpxMykyVpsq3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2QAPyLm;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB8E606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 05:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2QAPyLm
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so33341255ad.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 21:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796708293; x=1797313093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6U4ZNHAN3dGrcB2eBzv36pvHR4MpEIemhEeUe0ZGlQ=;
        b=T2QAPyLm6QpcAKA3c3crwB4Ht8jRYAA8Ld9rrtWqq5tCzO3eqLS2MpUwhYy43jldZa
         N2UqLeUZOv5Q2m8pd1EU1K9l0Yrqx0WXQ6S4Q2UnHjP8k4AWTxLZioLYkay8x1azDivQ
         Y/DXR63zbclzRBuOd0EF3BWjc8XKbKOQZReks5fuWJ/XK5ppmcGxb3SZOBVsjw043N4+
         Jf56maCiHeez0MbwiSi1kfcCJ5OgeIKTu2LWu1JvivT6EbPPtZ7P8r717uxdY+n7Ki9T
         ziQ/hTvTuVJ7k2c9V6puOwfNX+2potBvGowyJp+72d/cRZxPCSoN94Ny7DzN9yeN6bEv
         EoUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708293; x=1797313093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6U4ZNHAN3dGrcB2eBzv36pvHR4MpEIemhEeUe0ZGlQ=;
        b=ZbqDqWJ0qw4pcuhhHHJf1DqO5gjwCAtML9X+G8jg+aqT4Z5Wr7qNHUGVBF1pv9HWAS
         5Ej8lD0xXPrzPaWnzcmwFNW/VPZxtHWixJ3NNLXAs3OOPf+Pfil4OfhBnMdRmwYWTMj9
         ndYaiOYrrPQM7G1ouz8QJiXyO9xkkgIjlLFZCViHWvDWq251Ias2vMxNQv8TXrhJNEb7
         K+kKSW31C5SdDXkfdHpgsyAVi1MkhoVIb7EGAkZifarCWkkjRsYl3CKHG9EE6E8x0UX7
         7/OIw3TsnfmcVUalkBuovdDnDXi7jSKMNrVPJHqb1eF2GsrywqGuuDDaWKwURhBP4uN3
         PQiQ==
X-Forwarded-Encrypted: i=1; AL+hErHuPkCXG/33bKmuSW4BYK8/OGI5hv9eb+SPtglGc1yhjjwPUPfAB+y579NMwC+nIaI+C99cFv5XbnYo@vger.kernel.org
X-Gm-Message-State: AB4q+uHbUNHvCfTL7Q4FQoZIzDZWGIpPcDcGLExaKP6tNuX8ATsJlcWy
	HCVPzXzdnF4SW8NZZyTEZivtkuM7X2gRxxsEkUePjmGvRhYFbw3ChIwv
X-Gm-Gg: AZFdTZeIDLLkfrZx/k2LEVBsGKla3BdlTgY0+qlYUBSFMXcqHNCLzdtqY/CTT55Aurw
	QKycHOvQvY8wz1mAIoDJsp63f1sOb90NObOYPwyf/9SFTY9U95F1NIDtaDc4sz0/SxT64QzqUJ3
	rPrrkoD48YLo7jRy14hbkMu953iOrDyXGNPMAt+Kg/0c+CIiGmhddsiBVbYC0/LH60w4stCmS6t
	/CkWE8GbCg5q5LlChmAUdDXnKBdjKcH7oXZ0aSZwiSZAywxg1NHalak54Awuy4/ThKgobZfpt9A
	9/14ond0SgeajqQXYZR43HgK9N0OOGRI0Mlj1yxBQyRJsIhnV+QKNN64wTd0nA3ufPNNDs8CZmo
	dfhWw3xy94Qg7Nmh6FREwbpcMelKuEhiHgacxyi+CCpYvUMJEIAEc/6QE7jyO3yZRxVYLAreAG1
	8/xiLteCn0qE7inTV6zV+cS+bIXjPZwA5vgOAE/BazhJNz2zjD+IgOASp8R1h646h7l9eF8aP//
	yZ04zNgI3fu3DBkjvvE6gImJsN8D60P3xQvPAxuyfuluGpyec1rcqLCSlcGwp13YkgSUwWGsZ9S
	PW/H/tQmKoOOxVzs6aqAqJsrCIvvsroQDBIwhyjxvxoE9liOYW9qJxJi
X-Received: by 2002:a17:903:22c3:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f1ba173447mr136813195ad.31.1796708292591;
        Mon, 07 Dec 2026 21:38:12 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm60012965ad.10.2026.12.07.21.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:38:12 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/rxe: Fix lost send task wakeup when throttling on in-flight skbs
Date: Tue,  8 Dec 2026 05:38:01 +0000
Message-ID: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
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

When more than RXE_INFLIGHT_SKBS_PER_QP_HIGH skbs of a QP are in flight,
rxe_requester() sets qp->need_req_skb and stops. rxe_skb_tx_dtor()
schedules the send task again once the count drops below
RXE_INFLIGHT_SKBS_PER_QP_LOW, but only if it sees need_req_skb set.

The requester reads skb_out before it sets the flag. If every in-flight
skb is freed between the two, each destructor sees need_req_skb == 0
and does not schedule the send task. The requester then sets the flag
and stops, and no skb is left whose destructor could wake it:

  rxe_requester()                  rxe_skb_tx_dtor(), for each skb
  atomic_read(&qp->skb_out) == 65
                                   atomic_dec_return(&qp->skb_out)
                                   need_req_skb == 0: no wakeup
  qp->need_req_skb = 1
  goto exit

The send queue then waits for something else to run the send task. On
RC that is the next ACK or response from the peer, an ACK this QP sends
for an incoming request, or the retransmit timer if the QP has a timeout
set. On UD and UC it is only the next post_send or a move of the QP to
the error or SQD state, so a consumer that waits for send completions
before it posts more work waits forever.

Commit 9cc6290991e6 ("RDMA/rxe: Get rid of pkt resend on err") removed
a resend path that waited on need_req_skb in the same way, and noted
that "the skb may be sent to the destructor before the requester can
set the need_req_skb flag". The throttle in rxe_requester() has the
same race.

Set the flag, issue a full barrier and read skb_out again. If it is
still at or above the low mark, the destructor that takes it below sees
the flag: the smp_mb() after the store pairs with the full ordering of
atomic_dec_return() before the destructor reads need_req_skb, so either
the requester sees the lower count or the destructor sees the flag.
Otherwise the requester keeps sending. need_req_skb becomes an atomic_t
so that every access to it is marked.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Found by KCSAN while running SMC-R between two network namespaces over
a veth pair, with an rxe device on each end, on 292ac9b693fa: "data-race
in rxe_requester / rxe_skb_tx_dtor", the write of need_req_skb in
update_state() against the read in rxe_skb_tx_dtor(). That pair alone is
harmless, since the requester clears the flag only after it has sent a
packet and will run again. The lost wakeup is in the skb_out check and
flag set at the throttle in rxe_requester().

Tested in QEMU on 292ac9b693fa with syzbot's upstream config (KASAN,
lockdep), with a test-only mdelay(20) between the skb_out check and the
flag update and a print when the requester stops while none of the QP's
skbs is in flight. Without this patch, three of four 150-second runs
reached the throttle and the print came up 2, 1 and 2 times. With the
patch the requester never stopped with nothing in flight (0 prints in
the three of four runs that reached the throttle). Traffic kept going in
both cases; on RC the next ACK or the retransmit timer restarts the send
task. The lost wakeup was seen only with the delay; with udelay(300) a
150-second run showed none. Two more runs with only this patch gave no
lockdep, KASAN, WARNING or hung task reports. With syzbot's KCSAN config
the KCSAN report above came up 11 times in a 150-second run without the
patch and 0 times in a 150-second run with it. The UD and UC case, where
only the next post_send or a move to the error or SQD state restarts
the send task, was not tested.

need_req_skb is only set and read after this patch. If int with
READ_ONCE()/WRITE_ONCE() and smp_store_mb() is preferred over atomic_t,
that can go into a v2.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/sw/rxe/rxe_net.c   |    4 ++--
 drivers/infiniband/sw/rxe/rxe_qp.c    |    1 +
 drivers/infiniband/sw/rxe/rxe_req.c   |   11 ++++++++---
 drivers/infiniband/sw/rxe/rxe_verbs.h |    2 +-
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
index c572cda..9265e9b 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -458,8 +458,8 @@ static void rxe_skb_tx_dtor(struct sk_buff *skb)
 	int skb_out;
 
 	skb_out = atomic_dec_return(&qp->skb_out);
-	if (unlikely(qp->need_req_skb &&
-		skb_out < RXE_INFLIGHT_SKBS_PER_QP_LOW))
+	if (unlikely(atomic_read(&qp->need_req_skb) &&
+		     skb_out < RXE_INFLIGHT_SKBS_PER_QP_LOW))
 		rxe_sched_task(&qp->send_task);
 
 	rxe_put(qp);
diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
index fea55bc..db60907 100644
--- a/drivers/infiniband/sw/rxe/rxe_qp.c
+++ b/drivers/infiniband/sw/rxe/rxe_qp.c
@@ -230,6 +230,7 @@ static void rxe_qp_init_misc(struct rxe_dev *rxe, struct rxe_qp *qp,
 
 	atomic_set(&qp->ssn, 0);
 	atomic_set(&qp->skb_out, 0);
+	atomic_set(&qp->need_req_skb, 0);
 }
 
 static int rxe_init_sq(struct rxe_qp *qp, struct ib_qp_init_attr *init,
diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
index 4f353ab..c17b94d 100644
--- a/drivers/infiniband/sw/rxe/rxe_req.c
+++ b/drivers/infiniband/sw/rxe/rxe_req.c
@@ -593,7 +593,7 @@ static void update_state(struct rxe_qp *qp, struct rxe_pkt_info *pkt)
 		qp->req.wqe_index = queue_next_index(qp->sq.queue,
 						     qp->req.wqe_index);
 
-	qp->need_req_skb = 0;
+	atomic_set(&qp->need_req_skb, 0);
 
 	if (qp->qp_timeout_jiffies && !timer_pending(&qp->retrans_timer))
 		mod_timer(&qp->retrans_timer,
@@ -746,8 +746,13 @@ int rxe_requester(struct rxe_qp *qp)
 	/* Limit the number of inflight SKBs per QP */
 	if (unlikely(atomic_read(&qp->skb_out) >
 		     RXE_INFLIGHT_SKBS_PER_QP_HIGH)) {
-		qp->need_req_skb = 1;
-		goto exit;
+		atomic_set(&qp->need_req_skb, 1);
+		/* Ensure need_req_skb is visible before re-checking skb_out */
+		smp_mb();
+		if (likely(atomic_read(&qp->skb_out) >=
+			   RXE_INFLIGHT_SKBS_PER_QP_LOW))
+			goto exit;
+		atomic_set(&qp->need_req_skb, 0);
 	}
 
 	opcode = next_opcode(qp, wqe, wqe->wr.opcode);
diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/sw/rxe/rxe_verbs.h
index 80df376..6b93de3 100644
--- a/drivers/infiniband/sw/rxe/rxe_verbs.h
+++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
@@ -275,7 +275,7 @@ struct rxe_qp {
 
 	atomic_t		ssn;
 	atomic_t		skb_out;
-	int			need_req_skb;
+	atomic_t		need_req_skb;
 
 	/* Timer for retranmitting packet when ACKs have been lost. RC
 	 * only. The requester sets it when it is not already
-- 
2.53.0

