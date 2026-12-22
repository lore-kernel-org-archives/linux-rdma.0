Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980028;
	b=s405VghGDQinCNOiGQM/S5BtlvD4rq1iBu4qHBOnmHTt6ayb/kd5afHUU0Cd709ikfM0
	 Y9bwPzgcL/qUcJ1+83ZpSN9MoK+g8hBSlDBSjQp4Y9AeQ568y6crVKknHx1BrMYqszmFE
	 CN863c7va5isEPUhaQPH6wX/zUOQi353Jb7sn25SEFxddH4cRUigWOqnJdamIA1vAprrP
	 e+A41U+9eEifOvLcss/W92hsJJh0LgW2ewFof6eBDIHOnkrBk9ppM/mcpHDi0OhvHlNhI
	 KBibO6ZY4ruANBofX5v+CA1HBJ5SDuJ1PX4rCXed4WV7/ugZ4PhCt71Z2+X8P7rGYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
	b=GtnzSeLcD2bTawHDb6CNydW9oXS2YUKojKTyCsB6n7YZLA+0E98c7W09m1KgSg07uHkb
	 WkAOIzgMf4jJ9PUobb6vJslgABCNW8oB6u9YTQVVr/I1MARZgiHt5Phq8jK7GIgGGCOQE
	 IDfhRZuXQMvSbpWivtGB/23LzcW+QS/FJrXQMr9lmRRsTivTqG8WK7j5JuVWULFD/W5pB
	 x8fovy92qIF6tCwcZhpAFuL3MGtKVNc9QvsM6mpP3Im+tP5AGH5V44wxbcGeRvknzFMXJ
	 toy7LjiwJ7MwjYdIk6cLD12OsKfrd7zMyVQ9+fxJ0DC/wEOOMnLQM9rvwVe0nKdGb0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACU3ZlC;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E69606A334
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 22:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E69606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACU3ZlC
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56074c14164so13005631cf.0
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 14:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980027; x=1798584827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
        b=TACU3ZlCCNW0vAzx62Pm5PZASkz0+O9MqshkDuO1dMWsJQnl+DMWK9yqxBzRpYhYfn
         gyLRAVeyeVYyp+bzzqcDnHNTQOgXWFFDGeB68FTEx/k9DiyRzpkedtRnhx8GF4yQtKOM
         n90IjQm0T8gE00z3lXXCDHin3M3YnI/oQPHkZCYfrXbGJCRLFHP94Yl+g30mG2f3KtMR
         T3BevgiRW+GWcM2zNx4RJJhAMZGKtdJwx5qFlnH0bfRpCjiRiCkNtbKqA3lL0mjthaOr
         TxwfyvMmjG0QgoK+qawGGDJEZrJTzwRmSqVdkrJ0zFRaqeE+yhRxGjiwEc7vdmoH2QHA
         dh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980027; x=1798584827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2k0lhxXrLtwTWvUcGxnW492/lRKA5hcpO7CHpAun4c=;
        b=gTXZm/YwVsKpxdSgbsBWt8YJHuBJWccxd+C8tCu6s2Zv5SRUsNjAGyBEgltd5BgrpJ
         iHgE9OFSJjqsTlw3fdnYf6vQAqVfqTqgUIZGZmfVemM21EU7EfDXwNqUvJkUb2gWxucv
         rAMDESWHmpHxMv6qi0/S637kV/Sc9MAGwz668ODEz+cBn9IvKUhNB96sQ8ZR44WrEk+6
         Mw1xam2lXXnwv3G7hPYUXSQ3svQg5pL4wrIVY7Y8C3LWwFjZujQbr+2LwA5/m2OvblXr
         HCNeuBiYTXgDeCn0G2+Kkz+MBfmBkgyukaUbBa0DwfekvSGlO+6BkS4VjZSjkl4h2kzK
         JnLA==
X-Gm-Message-State: AB4q+uE989MX5CSM9gIaJ8DqqpcWKpK0xrpdChuE70w5/gqbAISny5Sg
	9uHm7nPg66E6W1z7oqMaBgvUr/UuRBUDodO15jhoJkXW0kS+WDswQUSu
X-Gm-Gg: AZFdTZfJyVTBVW1IDiCeNkq0eVrmY/cFmdBlsL+GLLRTRoqWmwdbiB4k/hJLLGudj9M
	MhFa6o9o0+t6EoAXURYXyDx2q7RfZwYow1iN7cEvibH/8IaektbGvSjgM+tkNK4yfR6aZfEwm2U
	QOW0ZPgQW32SWOn5RtwKadWZVhcBZw+Yxb07avupG6tYJKOJAAtisEybAfMC1PUNym60OHMgGaJ
	NWixoM0PAvv9LASR6fBr5hybRjDtzz9afVbHHPteMQ2g9Wi6xntqkcrLaWX2hOdaFlHfwuLYtm4
	KZAGGz/gB3ToVYkriTnWZ8qO9MuTaylE4h9yiRrUh/Ym2ddwwO/An23wlUrzh+s4HgiIK84ejxp
	qmyBftOASvLHfBwRsB+yY4/LNkEF9NrblA1RiZ5XNGwOO4yoNEFtl2e7PlWJtyZ9tkeiZtCQ4ZR
	7h9va1NgUAxb4cnlXzkLRIBTIjGunaUC17AMhAGN+5g3bT4lPLTr6xiRFHl9cLmgLcHWNJHshxa
	xNGcXDqPgWAl9Aj0JjUpCvo1t8Xh/UKh2qzmiFueDaDj+qQ8TJTLq9epucydXzf9YHYk+pSYbyH
	xc08TL6o65TXRWLqugI/e8jTJCSyJ8EOV94y+fTxKuZLbODVoPDdpMCWYRRCGlVIudFu+f8EUw8
	9gyIa3Jyiwf5bGhiIsqdfD2M5Gix7aHQLgdAOhxKhdNBk8KNIfTGdE/Vf
X-Received: by 2002:a05:622a:60a:b0:560:2391:3d93 with SMTP id d75a77b69052e-5608f472b04mr68701891cf.37.1797980027173;
        Tue, 22 Dec 2026 14:53:47 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm70639651cf.10.2026.12.22.14.53.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:53:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 2/2] RDMA/siw: Handle message lengths above INT_MAX
Date: Tue, 22 Dec 2026 14:53:40 -0800
Message-Id: <20261222225340.72928-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261222044323.48920-1-evanfengff@gmail.com>
References: <20261222044323.48920-1-evanfengff@gmail.com>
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

siw_check_sgl_tx() returns the sum of SGE lengths as an int. A valid
2 GiB RDMA WRITE then appears negative and fails with a local QP
operation error. siw_prepare_fpdu() and siw_check_mem() also narrow
message and SGE lengths to int.

Use unsigned lengths for those checks and reject SGL totals above
the advertised u32 message limit.

Fixes: b9be6f18cf9e ("rdma/siw: transmit path")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
QEMU: 2 GiB WRITE failed before and passed after; remote bytes checked.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/sw/siw/siw_mem.c   |  7 ++++---
 drivers/infiniband/sw/siw/siw_mem.h   |  2 +-
 drivers/infiniband/sw/siw/siw_qp_tx.c | 22 ++++++++++++++--------
 3 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_mem.c b/drivers/infiniband/sw/siw/siw_mem.c
index 2a08817d3cce..d7ac3ec9bf42 100644
--- a/drivers/infiniband/sw/siw/siw_mem.c
+++ b/drivers/infiniband/sw/siw/siw_mem.c
@@ -132,7 +132,7 @@ void siw_free_mem(struct kref *ref)
  *
  */
 int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
-		  enum ib_access_flags perms, int len)
+		  enum ib_access_flags perms, u32 len)
 {
 	if (!mem->stag_valid) {
 		siw_dbg_pd(pd, "STag 0x%08x invalid\n", mem->stag);
@@ -153,8 +153,9 @@ int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
 	/*
 	 * Check if access falls into valid memory interval.
 	 */
-	if (addr < mem->va || addr + len > mem->va + mem->len) {
-		siw_dbg_pd(pd, "MEM interval len %d\n", len);
+	if (addr < mem->va || addr - mem->va > mem->len ||
+	    len > mem->len - (addr - mem->va)) {
+		siw_dbg_pd(pd, "MEM interval len %u\n", len);
 		siw_dbg_pd(pd, "[0x%p, 0x%p] out of bounds\n",
 			   (void *)(uintptr_t)addr,
 			   (void *)(uintptr_t)(addr + len));
diff --git a/drivers/infiniband/sw/siw/siw_mem.h b/drivers/infiniband/sw/siw/siw_mem.h
index e4f3a5a4f81d..75201c4fd7d1 100644
--- a/drivers/infiniband/sw/siw/siw_mem.h
+++ b/drivers/infiniband/sw/siw/siw_mem.h
@@ -14,7 +14,7 @@ dma_addr_t siw_pbl_get_buffer(struct siw_pbl *pbl, u64 off, int *len, int *idx);
 struct siw_mem *siw_mem_id2obj(struct siw_device *sdev, int stag_index);
 int siw_invalidate_stag(struct ib_pd *pd, u32 stag);
 int siw_check_mem(struct ib_pd *pd, struct siw_mem *mem, u64 addr,
-		  enum ib_access_flags perms, int len);
+		  enum ib_access_flags perms, u32 len);
 int siw_check_sge(struct ib_pd *pd, struct siw_sge *sge,
 		  struct siw_mem *mem[], enum ib_access_flags perms,
 		  u32 off, u32 len);
diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 7190182f644c..7565f662a2d3 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -705,7 +705,7 @@ static void siw_update_tcpseg(struct siw_iwarp_tx *c_tx,
 static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
 {
 	struct siw_iwarp_tx *c_tx = &qp->tx_ctx;
-	int data_len;
+	u32 data_len;
 
 	c_tx->ctrl_len =
 		iwarp_pktinfo[__rdmap_get_opcode(&c_tx->pkt.ctrl)].hdr_len;
@@ -722,7 +722,8 @@ static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
 			cpu_to_be64(wqe->sqe.raddr + wqe->processed);
 
 	data_len = wqe->bytes - wqe->processed;
-	if (data_len + c_tx->ctrl_len + MPA_CRC_SIZE > c_tx->tcp_seglen) {
+	if ((u64)data_len + c_tx->ctrl_len + MPA_CRC_SIZE >
+	    c_tx->tcp_seglen) {
 		/* Trim DDP payload to fit into current TCP segment */
 		data_len = c_tx->tcp_seglen - (c_tx->ctrl_len + MPA_CRC_SIZE);
 		c_tx->pkt.ctrl.ddp_rdmap_ctrl &= ~DDP_FLAG_LAST;
@@ -756,19 +757,21 @@ static void siw_prepare_fpdu(struct siw_qp *qp, struct siw_wqe *wqe)
  * @pd:		Protection Domain SGL should belong to
  * @wqe:	WQE to be checked
  * @perms:	requested access permissions
+ * @bytes:	total length of SGL
  *
  */
 
 static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
-			    enum ib_access_flags perms)
+			    enum ib_access_flags perms, u32 *bytes)
 {
 	struct siw_sge *sge = &wqe->sqe.sge[0];
-	int i, j = 0, len, num_sge = wqe->sqe.num_sge;
+	int i, j = 0, num_sge = wqe->sqe.num_sge;
+	u64 len = 0;
 
 	if (unlikely(num_sge > SIW_MAX_SGE))
 		return -EINVAL;
 
-	for (i = 0, len = 0; num_sge; num_sge--, i++, sge++) {
+	for (i = 0; num_sge; num_sge--, i++, sge++) {
 		/*
 		 * rdma verbs: do not check stag for a zero length sge
 		 */
@@ -787,10 +790,13 @@ static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
 		}
 		j++;
 		len += sge->length;
+		if (len > U32_MAX)
+			return -EMSGSIZE;
 	}
 	if (j)
 		wqe->sqe.num_sge = j;
-	return len;
+	*bytes = len;
+	return 0;
 }
 
 /*
@@ -827,7 +833,8 @@ static int siw_qp_sq_proc_tx(struct siw_qp *qp, struct siw_wqe *wqe)
 					wqe->sqe.num_sge = 1;
 				}
 
-				rv = siw_check_sgl_tx(qp->pd, wqe, perms);
+				rv = siw_check_sgl_tx(qp->pd, wqe, perms,
+						      &wqe->bytes);
 				if (rv < 0) {
 					if (tx_type(wqe) ==
 					    SIW_OP_READ_RESPONSE)
@@ -835,7 +842,6 @@ static int siw_qp_sq_proc_tx(struct siw_qp *qp, struct siw_wqe *wqe)
 					rv = -EINVAL;
 					goto tx_error;
 				}
-				wqe->bytes = rv;
 			} else {
 				wqe->bytes = 0;
 			}
-- 
2.39.3 (Apple Git-146)

