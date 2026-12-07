Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663885;
	b=Zr3rkO9CGUT6bXVZIggEWS6ID8ayRatvE9ApV9jHqXGBrZOMQqllcEsZcy79/biPHkup
	 ifm7bm/aZ2VzzEpnAZ3tMfMt4zB9wrFeBRmQUrM29wEqdW+oc+xlfhyvRd6kfyezupbo4
	 McIQqiMtUnM7sk6Zod9H0p011MCgKWc3GOsSWgmCNzeHCm2hEWpXbiBrExHxz89E8Fg/F
	 gJLSgFMl6HClzjcYme8U1vDjhvsaBmSi731xrsuWMr3MefaIMq2+YYK2RU6lfZsVHlDsi
	 McURcXwu4vFSSvYGi1jHYTS+4pruyR+Ckd9bHi5XeW+3nkmgfNIUDl3lu2kg7h7CBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AqIllieYn69RBKJh1NEJLFBzsQXIBfoKN1TEtY+6hzU=;
	b=e4WQydzx/LRfcsgCyjcfpIXZ9dzIWO0mnDZUz/xt73F3FM4i4dxhy/DkLw/v59T1TMtk
	 bbxj4uMhT5CsanV9Z8N58aB4yAasmE9AuMxqa75yChv4dfYfJv5u4BvvCcQW2JMjedLxp
	 OI8F2Xs1sB5AZHerwbYvxhTTOga6t0Y/LI2vx2t+SRci1JyvgABVoKwPz8g9SSrqRKr9C
	 17xb8/ktQafa5Q4oHfwf+8DtbOK2X9BDm3sQklLyIWGsvzP5U/wTlYfcjwOIxKN3ZXP85
	 /SosxuJWqRv9pAurYk9NKVcwe888Et4kIRugVDN3mG21Omdb6I7aF0G6ZdCSW8rb8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuaWQcEc;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA91606A321
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 17:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuaWQcEc
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so9463eec.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 09:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663884; x=1797268684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AqIllieYn69RBKJh1NEJLFBzsQXIBfoKN1TEtY+6hzU=;
        b=DuaWQcEcDNfTTbMJNNGSAWViEJHMnEHzZ1H71+00/A7m8kuztYJE3vh7iNSEyzMfxD
         9fzManXC3BvoYGpvjPb3grbZiIgVCSGDgFuqbdqoHj44fZlHYOMRpw4kTcad+7qOxidv
         UmRYcR2QVIu3E3XxiCaHpfQcZaOBhvNPsPtjQ5qe8ATai1C8jDRfiPOQrenZ2ayI8RSc
         nVCbJ6Pazejo5NWTc83lPXxZYx2YxIRY25W/MsYammpSb2lS6y7+D5UX5YdHqvUN+wQC
         e+yY8eUPHJCiWQXKDMiLNbU9NVxN7NvvCZlImN9yGrJHJ5kGHaumeNwLWJYuPgCh+dLe
         F29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663884; x=1797268684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqIllieYn69RBKJh1NEJLFBzsQXIBfoKN1TEtY+6hzU=;
        b=qjgslYBr265DeYi+c/jbLc0w8dr3llwI10T1bhiXZLqjDYzELTBZx8hmOAgYOrmovJ
         GHYtgP/RbdyC2J3/DcobdU+lQ55dDfy2FULqEt5xOIrZ8pS7Le1zqtscb7cGtx7DFSOJ
         D+Y3cgzUJIgQrO2Y7707P8yuBQfQlxjm+uwYR9RHUp6nxbz6mO+mCICh4tZySQWlL6gl
         NLrLEaBO5mvCpVXIKraT7hv5sAg2NZEl5FUrYIbekBJcJyHEkRTvJHpz72m0K0xGR2+U
         7deavP5YvI9m/w07OITevAgME4Tj1N7d2hjLdySaJi0m+eTMhzasRbgF9M40Kl8Lz5ty
         +7VQ==
X-Forwarded-Encrypted: i=1; AL+hErE7pnB9vWTTpu9EXfUw2hvSo0GCv+hORi97GpSMG6qF2TlY0fd3SG6M/4SgZoTY44vY+YQ38zHTlUql@vger.kernel.org
X-Gm-Message-State: APuU4Z/D7dl1GzoilLSgAkhepB/l4oXEc8ITrc+BKhL2NHoAm3cm4MKo
	QHXlCdo/4xqbg78yBr15YvlMDF1b93FEtCQX8IR8Q+jMBCWUyZKvZHpG
X-Gm-Gg: AZFdTZceXX9kfUqkCx8/cfR4YejZOgBv806Gh8LZAynf1K+ku5FdYx2m+UNNvLjrLMt
	QEQMCQozbM8m5LlHiASPCcC1MlOHPuJ5AULx+4MjOte1uj4UsMLpadNogiQx2ps4AyXNOyXvZ/x
	XEd4LhDtaEyun69cSM2oHSmlQ9CP5Iu+bRVm14xl0gRfhUHg3R4brKkWZHGV2hqa+TXwOMNm8I8
	KpA2hkaxy9WH791qOA04nPUkVhEPqATgqETQ9YnFM1CtpI6jATvOsjCeMSaeLZSMZFLYP2v+ay6
	mCUWxca0jQBaR+UatU3ZyVVB+yg/tl1WCqHXYko+5UxrLElsu2U2Tw5AizfssmNreGWn0LIggOu
	soHzB1jCcw+d9XvaxP2ZZMkdZK63O4aeRQbmKQPZ9QXfs9eRgrtQgNSw+CD8nEkxUvltewJeMqd
	QOdj72Aj4lGRwdWgBMwBxrfP9/lkWQjOPXmQpQOi4VQXBd2Rnt7PeFITOqFNQl+OeQ+QGOqBBhw
	ja98vSW42LRGbNEq7XoD/KM2yg6glRl1y3nJcBX4Ln68X88D6zqrQyyDZtJbmBTcBE3pQdYeF5T
	gFnzE+6ez6LG/rQLasER0HmsC4o8TjI6Bww37JHDID2b10mO4GTK8r7A
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr11186322eec.11.1796663883998;
        Mon, 07 Dec 2026 09:18:03 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm44818870eec.5.2026.12.07.09.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:18:03 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	syzbot+6399057c18cbdc3e3605@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] RDMA/rxe: Hold the req_pkts lock when peeking at the next request
Date: Mon,  7 Dec 2026 17:17:53 +0000
Message-ID: <20261207171753.1232580-1-zhangjiayi1014@gmail.com>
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

get_req() takes the next request packet with skb_peek(&qp->req_pkts)
but does not hold the queue lock. Packets are added by
rxe_resp_queue_pkt() with skb_queue_tail(), which does take it, and
syzbot reports the race:

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

skb_peek() needs the list lock unless the queue is private, and
req_pkts is not. rxe_rcv() adds request packets to it from the UDP
receive path and from rxe_loopback(), and rxe_rcv_mcast_pkt() adds
clones of multicast packets.

If the receiver sees the queue as empty, nothing is lost, because
rxe_resp_queue_pkt() schedules the receive task again after the insert.
If it sees the new skb, it goes on to read the rxe_pkt_info in skb->cb.
For unicast packets that is fine: the fields it reads are written
before check_type_state() releases qp->state_lock, and that unlock
followed by the lock in skb_queue_tail() orders them before the insert.

Multicast clones have no such release. rxe_rcv_mcast_pkt() clones the
skb, which copies cb, and queues the clone with no release or barrier
in between. The first release after these stores is the unlock at the
end of skb_queue_tail(), after the clone is already linked in, so it
orders them only for a reader that takes the same lock. On a weakly
ordered CPU the receiver can find the clone at the head of the queue
and still read stale pkt->hdr, pkt->paylen or pkt->mask.

Take req_pkts.lock around skb_peek(), with irqsave like the other users
of the lock. The skb can still be used after the lock is dropped,
because packets are removed from req_pkts only by rxe_receiver(),
which never runs twice at the same time for one QP.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Reported-by: syzbot+6399057c18cbdc3e3605@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6399057c18cbdc3e3605
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The report reproduces in QEMU on 292ac9b693fa with syzbot's KCSAN
config, KCSAN switched on at boot and CONFIG_DIBS_LO off so that SMC
does not pick SMC-D. The test runs SMC-R between two network namespaces
joined by a veth pair, with an rxe device on each end, for 150 seconds.
Without this patch the same report (reader at rxe_resp.c:62, the head
pointer changing from the empty list to an skb) came up 43, 45 and 45
times in three runs. With the patch, 0 in three runs, with about the
same traffic (around 1.7 million packets into the receiving device per
run). In these runs the writer is the UDP receive path rather than
rxe_loopback(). Three more runs with syzbot's upstream config (KASAN,
lockdep) gave no lockdep, KASAN or hung task reports with the patch.

The multicast case was not tested on arm64; that part comes from
reading the code. The test program is available on request.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/sw/rxe/rxe_resp.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 1b7f317..3b312a9 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
 				       struct rxe_pkt_info **pkt_p)
 {
 	struct sk_buff *skb;
+	unsigned long flags;
 
+	spin_lock_irqsave(&qp->req_pkts.lock, flags);
 	skb = skb_peek(&qp->req_pkts);
+	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
 	if (!skb)
 		return RESPST_EXIT;
 
-- 
2.53.0

