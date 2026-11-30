Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019237;
	b=R6R4G6NpM5M8RjK2SSkBbAOGfAZt4SDtV2EmV47vmqT41xfA4OM3KjIh4MsjIX3IiRvG
	 WvMxdx16nbuyJBdKFJBLIpwiU7tQciWs24FP3HHNhnT2Va1QXw8sYzLys9Tyy9wA7WtWB
	 FGu8bLf0zjzWL93BNwyXnQ5tpVTa/rzeMcWSid3P4mT5YHzsLclNWdYO1/Ezz5mZeIK3x
	 orIV0fic2UNPgRhbyiY3mW1M6fPYlbcoCtTn9eL+9R7719Q5ViWcQ+HZ9n22NpqAhDqje
	 WOa/Thb8Wqjo1ZGvmUayhv6O7++8bTEAEM8cu7hkToryA+B2eyi7FZteRub80XD619Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
	b=AC5Aer9+VnMT+gaABDMpU9vfpE6ALRQaHoyR4pVAc1LU/E10gCeCqz1Z8crI6HAGAhiM
	 42uliehhGD+fGvr+z5/IS+atp6WhR7+aoVcHDEX4gTKaedHy+w5w6vquKKkcNTwQ/UiQj
	 rNgjzPENFb2fGNhk0DkQPCo8d+yIeMGz3HTL5cxHUcJoCaMEl73WigBrNRBJkj7FnEP0t
	 Gyvq5jGQeBAPLQ41qf5z1fqZ7amUbo7R/YTeT+CZWzrSuiWvYlBBuU8CT+8/4Ai5N8upU
	 e/ekhRAD6QO44aFaUTWeV5UBKpRfTIhTsYchoCIEq5AQz1mOy9tZaXPazB0Rfr03XEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC4R2t39;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3337606A336
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 06:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3337606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC4R2t39
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b3ada81853so10077245c88.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 22:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019236; x=1796624036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
        b=jC4R2t39QI0qDgt6D/ZIHzEfOjXFug9NCmR5RHWDNNy/ar0y51EIS656vbNYzkZQA6
         6lxzkqVrTA7PXoNkSD7et6shcocSACxvvMNKMoZHQvjjnzhR19hzxxfntc8yMCcAFGyx
         siffxdy7t/y1kGUr7qv9TBPYfJPLD2rVPWaEYUYf5fd2DB4VZotKR+2nHZKllZ+jZ0qq
         eZz2aNzz7qcLscf0Tc+6yJD8eUBCJZDBJb82Fnevv5wayMreJMkAbIhDWmmM89swvv/0
         O3Lmqljhv5m0ibD5Nd7L44Bk1TWnG9lBGG1qOpg0BEhuJJXd9mV6aD/wF+YxdVFe7Bkp
         QgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019236; x=1796624036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
        b=WrY9vbORJ5GmYLRU83iDrIPYvRxqivoOh/b6cTyF32Qt+3TwnX+K2Kc0W5oHrv0hPY
         6sRWWhpIHNI8tWlt6O0F4jHxFe0g0J8V2WCY82N0kBo71QvB9uVJuCbwjLSUNQTT8eEL
         JchVnqiCv7BmmK/B9dYSnzyyBy6vbdZL/j1MrBKs4IuNDe66OVukGr12eQ9z9rcBloyU
         hD1D6mfigKVeHhzsYVI85JgycfsJSQgz1PP07ECkr2sCAp/Y710HtV0KkGRMQKZEehxJ
         ceoxqU9O5uXTmmi3qkiBMm3rW5pMDpu8DfOqtLeAGABRWOcathBFp1ZTRUjee+wIs5+L
         bF4g==
X-Gm-Message-State: APuU4Z+zUrsOrxePoTqYwR41RgEugwFQlw1F20s+vTHwGqj0jL9cPZnN
	eIzQVmZ4NteElBIaT0Ddq+BC6/kOtkqvcdtRsHdADaxOaKWnjawq2SxD
X-Gm-Gg: AZFdTZdq8vPGlNhqmE5eHp/93DEEk/V35bxCUvc5DAiJH4OSDDXDYJ5iovciXdyQjdb
	9c6l6Y43ypFX0aNjPdti83jBQNxJK3Qj3lzXtxLyBNvFD+2qoktLEuKUQfUqwyQ0iqyc0lKK2vn
	UrIONdsxZmRax0SATHZNmcnqbN2L9Ylhkz342e2E0G2cN6a1zix+fwgdeK5PyfGtePipAi04s1L
	qDNcUJh5IiGBXCzDMABSFrbTCSzhwXvaqsIGpfJLxdhWRXDI+H1XguXDjRwlKmDJeXwoIQoVWbH
	0zmAwwz9p7Dscf8lm2ApN9TmnjpvuYfYneGuxKqzhJa4ObTGLLMYx6/DWKoimj3r78vdOs1asmP
	C4KB64mVHKwvQf4KwJbrr4ffQ88mW+nvTGGIQ6hHpCblSS7c3hCrq/tQJQHI82SEposwRx/a4S4
	0YV2/OHVbgtICvyy1mbZTNiPDklettPta/0PEAgy1vasfMmvCHbyRYcrGlu5v5mFZzU2Y0pYZVf
	3IRKy/kcEYHGyKDBNBXKEqVP1sl1hg5r+/JymrJaDilv579t6wRv9UPYCy1vtAGCBnukaxHP3vA
	0RazeVIb+V6bUe1eaEBXZUtwWxVBemiy+/wdwrUMVIBCSvXWrEf0IQ==
X-Received: by 2002:a05:7022:e80a:b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b5567c0ea6mr32853223c88.5.1796019235835;
        Sun, 29 Nov 2026 22:13:55 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm75233438c88.12.2026.11.29.22.13.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:13:55 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	bobtobabz@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/siw: avoid exposing kernel addresses in Read requests
Date: Mon, 30 Nov 2026 15:13:47 +0900
Message-ID: <20261130061347.50309-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

siw_qp_prepare_tx() copies the local sink SGE address into the Tagged
Offset of an outgoing RDMA Read Request. For kernel consumers using
virtual DMA, this is a kernel virtual address. An unauthenticated peer
can trigger this disclosure through an RPC-over-RDMA Read chunk before
the server processes the RPC credentials.

Use a zero-based sink Tagged Offset for Reads on kernel QPs and expect
the same initial offset when receiving the response. The outstanding
Read queue already retains the local SGE, and siw_proc_rresp() uses that
SGE for the local access check and data placement. Keep that address
unchanged and advance the wire offset as response segments arrive.

RFC 5040 Sections 4.4 and 5.2.2 allow a zero initial Tagged Offset and
require the peer to return Read responses in request order. No peer-side
change is needed. Preserve the existing offsets for userspace QPs and
leave RDMA Write and Read Response transmission unchanged.

The patch applies cleanly to nfsd-testing at
commit 36fd4049e3c2bb901118e11be63bf7a7922bea8c ("NFSD: Remove the
dead session slot retirement code"). The affected SIW files match the
RDMA for-rc patch base, e7732ec135b501e87ab060d992b3b5f2ec4396c9.
Both x86-64 kernels used in the runtime tests below built with GCC
12.2, W=1, CONFIG_WERROR=y, CONFIG_RDMA_SIW=y, and RPC-over-RDMA
enabled.

In a two-VM Soft-iWARP test, a raw MPA peer running as uid/gid 65534 with
no capabilities and NoNewPrivs set triggered eight NFSv4 NULL calls with
a four-byte Read chunk. Before this change, all eight Read Requests
exposed the same kernel virtual address as SinkTO. After this change, all
eight carried a zero SinkTO. In both runs, every Read completed and
received its matching RPC reply. No WARN, Oops, or panic occurred.

The patched kernel also completed four outstanding Reads, a segmented
Read Response, and MPA CRC, exercising SIW_OP_READ_LOCAL_INV. A userspace
QP control retained its original nonzero address on the wire. Repeating
the kernel-QP tests with Generic KASAN and lockdep produced no diagnostic.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: b9be6f18cf9e ("rdma/siw: transmit path")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 drivers/infiniband/sw/siw/siw.h       | 5 +++++
 drivers/infiniband/sw/siw/siw_qp_rx.c | 3 ++-
 drivers/infiniband/sw/siw/siw_qp_tx.c | 6 ++++--
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw.h b/drivers/infiniband/sw/siw/siw.h
index 4ec9c2ac75e7b..692d0017807d7 100644
--- a/drivers/infiniband/sw/siw/siw.h
+++ b/drivers/infiniband/sw/siw/siw.h
@@ -478,6 +478,11 @@ struct siw_qp {
 #define rx_type(wqe) ((wqe)->rqe.opcode)
 #define tx_flags(wqe) ((wqe)->sqe.flags)
 
+static inline u64 siw_read_wire_offset(const struct siw_qp *qp, u64 laddr)
+{
+	return rdma_is_kernel_res(&qp->base_qp.res) ? 0 : laddr;
+}
+
 struct iwarp_msg_info {
 	int hdr_len;
 	struct iwarp_ctrl ctrl;
diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index e5b641c8d694a..608bb442d42b6 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -174,7 +174,8 @@ static int siw_rresp_check_ntoh(struct siw_rx_stream *srx,
 
 	if (frx->first_ddp_seg) {
 		srx->ddp_stag = wqe->sqe.sge[0].lkey;
-		srx->ddp_to = wqe->sqe.sge[0].laddr;
+		srx->ddp_to = siw_read_wire_offset(rx_qp(srx),
+						   wqe->sqe.sge[0].laddr);
 		frx->pbl_idx = 0;
 	}
 	/* Below checks extend beyond the semantics of DDP, and
diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 2675bc0b20195..7d1cf94f8382c 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -118,6 +118,7 @@ static int siw_qp_prepare_tx(struct siw_iwarp_tx *c_tx)
 {
 	struct siw_wqe *wqe = &c_tx->wqe_active;
 	char *crc = NULL;
+	u64 sink_to;
 	int data = 0;
 
 	switch (tx_type(wqe)) {
@@ -133,8 +134,9 @@ static int siw_qp_prepare_tx(struct siw_iwarp_tx *c_tx)
 			htonl(++c_tx->ddp_msn[RDMAP_UNTAGGED_QN_RDMA_READ]);
 		c_tx->pkt.rreq.ddp_mo = 0;
 		c_tx->pkt.rreq.sink_stag = htonl(wqe->sqe.sge[0].lkey);
-		c_tx->pkt.rreq.sink_to =
-			cpu_to_be64(wqe->sqe.sge[0].laddr);
+		sink_to = siw_read_wire_offset(tx_qp(c_tx),
+					       wqe->sqe.sge[0].laddr);
+		c_tx->pkt.rreq.sink_to = cpu_to_be64(sink_to);
 		c_tx->pkt.rreq.source_stag = htonl(wqe->sqe.rkey);
 		c_tx->pkt.rreq.source_to = cpu_to_be64(wqe->sqe.raddr);
 		c_tx->pkt.rreq.read_size = htonl(wqe->sqe.sge[0].length);

base-commit: e7732ec135b501e87ab060d992b3b5f2ec4396c9
-- 
2.50.1 (Apple Git-155)

