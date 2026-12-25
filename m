Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227230;
	b=fGiMhe4sy1kck2yZmss9NHxJ2ks3Cn7GIsYM1JDKqoJTjXdA6VrmphmrLereQV13wMXT
	 yllItPZLadoU/BpeIqjdQP5DWTvZsJHqcBEtdCz0qunCSSDrdeTznPjTh0u86aGzzKoEe
	 1x9qGj0Ux4rIlP8Y13UbIfuWyV+qoAIsPlOXYFvNWB+8wg4CQe1oA9jgim6P/kEFpB5Yo
	 wjRwXE6SUgozR7P5fTN+MKSvSMZ+OPi+f6KNLx55Sptz6PeSe3QtCi+5CSkuU6ZzMKTHn
	 rteD0n+1jQktyTP6Z+an/4XzU61RI8JUHXaySLmHJkV+XgGhqcs4xmvoulHhdlN9aXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pi1GCNbSLgE/Tk0OUnOfaVumLcbSeQhZc7nbyUk8K+U=;
	b=FEmhWTZFwyjjFANvBiiF20hYzb70jE/OrJtORpEh8Vh9iHEIVGTaD+U6rb0Vcg/NuE0X
	 diXu/+H5d0OBzJw9pkt8j/Sma5kKIBpp89xsUcsQCEW2YMSRSYNuIIEInGq/TEu1fEIP0
	 Km8ePFJ20ur0GA3NQTKbuVSEQTJjBuqApLW3t6mj7WebMXDh0SHXSu7fSVRT89qG5dBkc
	 1r5oPeX1yy9lZz2mcfoFSBrKKmdfvMaRt0XQ92LWS8qiF0hAtFJycinsU/5R8579ZU2fe
	 4+2rctyN9hZfV3wrnt7n2KLXMSWX8TcEXc4HPtzo34+uI4j07mlw9HbEmV/xMfWtqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B89RMR7m;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189DD606A31F
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B89RMR7m
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6244857eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 11:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227229; x=1798832029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pi1GCNbSLgE/Tk0OUnOfaVumLcbSeQhZc7nbyUk8K+U=;
        b=B89RMR7mqoDKyN8HH7sfzUifO3hxIhsi1u0eKcC7I5X64C8Gpfefr4Sj6vfcUi9xne
         Kj3F+AFYZJStq8TE7xf7hwsEcDX3CsIuAoaWSV0P5LtqoqNgCg9elqwy7OxQyTuPvOVD
         3A6yHwHiMon7koAoWPecpjivLL7IjEs7F2fwd1LBOm3NnfCwVtZtltleAMTt/LDDGr9z
         EztdPprfrMEFZuDut79ucVsM9MrpXZsYeAQg1H8NPVddAn6JuefEETDT8do1xxTVG9OF
         9kJrie4SsBK761Nv9vD/qTVLfG8s1QXe7b+K/Q+VpjqP+4CiAoJ2dCnLgnzhgf1IC2oh
         IF0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227229; x=1798832029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pi1GCNbSLgE/Tk0OUnOfaVumLcbSeQhZc7nbyUk8K+U=;
        b=R0T29Q6QLsCXD4rLvMkIP5oewbZiidkgbM+XQ9Tvk3fZvPE25RvWOBKmD768ey80uN
         x4Uue7xdsWwigKbDRXxUBn4uMlOm3KZ5YBa50mnPRQwErOAcvFoNQotdCbPSntM87qad
         qk/6LCLyR6ZqBRfSY3e1hN0su/cPVNNT+QOKsKYq3+mFk3ohzBSDUBZ7GKQISgeFHAAv
         ieYvDJyXeilBbnMQjqE95EoB5yZmzJV7+Wt7/aTL0j8Z4eqPBSqTq/tMQMY3O4f9oyTC
         ZWmMWzYiGeQN0MR4D9h5p2LA6aatSj16AqPaMmWqiSpY0fAAEPDPVVg2tGIbgUoS5xfx
         Uzow==
X-Forwarded-Encrypted: i=1; AL+hErGVmRNqW4fs9z8gHl44kYOaeKIsdWVCKfaQUu6ULqduxoyRWUa6GlWd2alf39ASHQ+sWf/zQ52BZ7ix@vger.kernel.org
X-Gm-Message-State: AB4q+uH+bo6LY2tVgvWGB+GDnTB1kKN0nYb74RT2oFUvJJaDG3KkTQHi
	3/jlgvC0PHWLnh3TMVwVxeYm9U5xOrBouKUWzIM+jYhihDzMKsFcG6MW
X-Gm-Gg: AZFdTZe4bn+L5HDTFYR6xb8oXkcPmSZdM7zUlRRIEr7kqhUsYMoKgXV0vmyEgRBjVTi
	eO/QDOD2bNJr8GbQW+Z6Cp9HqibeSp/YsWspFVWXJE6EkpyKn7Zc+Ooe8J0IiNmk15goElfcMPh
	2hsN8ixbVBzUB9lkqJdzXT5n24qpQ7iZ6nNTxNo2XMiYR7JavjCRvx3wiMnW7ZkTA1RzCJ3eMyM
	6RaWcc3tBnRDWJk+H5E2Z99Evt+6y7JN6zTkZBIKutJOq1kaL1OPwecljecjh77RO/TsUhdRyEI
	Y0cO0gg54WkKlyqScYCuGt/AYnJWQfRdiJNpjgoFs7XYGZasRyBWeU9Jz2nJS1iYHeNYaMHqNPg
	y11CSwZvOqtjBUpmYPYkRNo+xjEdidYBhPusRgFW2fu1S+WydgG2uuRnULYLC7JdYkwq1DzdXlZ
	g4ReohXSc81xQp6s4AponL7CK8bh6EZHhhykdWNLqmcmjj8lHXSbbSL2u0iz3mkrWU1+QQTX9gF
	PxH4ElJutThl+KXnvV3AO2ehUYs7SEhDN00mL1tutYVnvCZNcTs1daSGTrSxq1oAVDTq/a7JPqP
	frmOfhcy+zbrjxKfJ2lifb4yUiD5s3MaQOjthfI5VMZyq9FvPxytPZMoeMNClMLMC7n66brIsSf
	8WiO+BNnvwojCGgVXywdEzr7Sw/GyJhI+vxv7qQ/wLlXRNpps+/n38YUU/eKOcyR+96unEG3iYI
	fb9H1N8/5wPbLxiUPIqVLx4R0=
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c9b837494bmr11787286c88.32.1798227229008;
        Fri, 25 Dec 2026 11:33:49 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm59404679c88.13.2026.12.25.11.33.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:33:48 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Daisuke Matsuda <matsuda-daisuke@fujitsu.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next] RDMA/rxe: Translate ODP IOVAs to user addresses
Date: Fri, 25 Dec 2026 11:33:44 -0800
Message-Id: <20261225193344.98893-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

An ODP MR can use an IOVA base different from its user address.
RXE indexes the ODP page array and faults using the IOVA. With a
shifted base, RDMA READ returns another page and WRITE modifies it;
a zero-based MR fails remote access.

Translate IOVAs to user addresses for ODP faults, copies, atomics,
flushes and prefetches. The prefetch paths take the IOVA and the
length from userspace, so check them with mr_check_range() before
translating, as mlx5's pagefault_mr() bounds io_virt and bcnt
against ibmr.iova and ib_umem_end().

Fixes: 2fae67ab63db ("RDMA/rxe: Add support for Send/Recv/Write/Read with ODP")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in arm64 RXE QEMU with KASAN and lockdep: on a shifted ODP MR, READ,
WRITE, atomic fetch-and-add and synchronous prefetch used the wrong page or
failed before this patch and were correct with it; a zero-based MR failed on
its first remote access; equal-base and pinned MRs did not change, and a
prefetch past the end of the MR is refused by both kernels. The asynchronous
prefetch answers before its work runs, and the persistent flush and the atomic
write need pmem, so those three paths were read, not run.
Found with the help of an AI coding assistant.

 drivers/infiniband/sw/rxe/rxe_odp.c | 31 +++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_odp.c b/drivers/infiniband/sw/rxe/rxe_odp.c
index 522013ce22a2..faad87f5574a 100644
--- a/drivers/infiniband/sw/rxe/rxe_odp.c
+++ b/drivers/infiniband/sw/rxe/rxe_odp.c
@@ -161,6 +161,11 @@ static unsigned long rxe_odp_iova_to_page_offset(struct ib_umem_odp *umem_odp, u
 	return iova & (BIT(umem_odp->page_shift) - 1);
 }
 
+static u64 rxe_odp_iova_to_va(struct rxe_mr *mr, u64 iova)
+{
+	return mr->umem->address + (iova - mr->ibmr.iova);
+}
+
 static int rxe_odp_map_range_and_lock(struct rxe_mr *mr, u64 iova,
 				      unsigned int length, u32 flags)
 {
@@ -257,6 +262,7 @@ int rxe_odp_mr_copy(struct rxe_mr *mr, u64 iova, void *addr,
 		return -EINVAL;
 	}
 
+	iova = rxe_odp_iova_to_va(mr, iova);
 	err = rxe_odp_map_range_and_lock(mr, iova, length, flags);
 	if (err)
 		return err;
@@ -291,6 +297,7 @@ static enum resp_states rxe_odp_do_atomic_op(struct rxe_mr *mr, u64 iova,
 		return RESPST_ERR_RKEY_VIOLATION;
 	}
 
+	iova = rxe_odp_iova_to_va(mr, iova);
 	page_offset = rxe_odp_iova_to_page_offset(umem_odp, iova);
 	if (unlikely(page_offset & 0x7)) {
 		rxe_dbg_mr(mr, "iova not aligned\n");
@@ -325,8 +332,8 @@ enum resp_states rxe_odp_atomic_op(struct rxe_mr *mr, u64 iova, int opcode,
 	struct ib_umem_odp *umem_odp = to_ib_umem_odp(mr->umem);
 	int err;
 
-	err = rxe_odp_map_range_and_lock(mr, iova, sizeof(char),
-					 RXE_PAGEFAULT_DEFAULT);
+	err = rxe_odp_map_range_and_lock(mr, rxe_odp_iova_to_va(mr, iova),
+					 sizeof(char), RXE_PAGEFAULT_DEFAULT);
 	if (err < 0)
 		return RESPST_ERR_RKEY_VIOLATION;
 
@@ -348,6 +355,8 @@ int rxe_odp_flush_pmem_iova(struct rxe_mr *mr, u64 iova,
 	int err;
 	u8 *va;
 
+	iova = rxe_odp_iova_to_va(mr, iova);
+
 	/* A flush never modifies memory; read-only access suffices. */
 	err = rxe_odp_map_range_and_lock(mr, iova, length,
 					 RXE_PAGEFAULT_RDONLY);
@@ -392,6 +401,7 @@ enum resp_states rxe_odp_do_atomic_write(struct rxe_mr *mr, u64 iova, u64 value)
 		return RESPST_ERR_RKEY_VIOLATION;
 	}
 
+	iova = rxe_odp_iova_to_va(mr, iova);
 	err = rxe_odp_map_range_and_lock(mr, iova, sizeof(value),
 					 RXE_PAGEFAULT_DEFAULT);
 	if (err)
@@ -443,9 +453,16 @@ static void rxe_ib_prefetch_mr_work(struct work_struct *w)
 	WARN_ON(!work->num_sge);
 	for (i = 0; i < work->num_sge; ++i) {
 		struct ib_umem_odp *umem_odp;
+		u64 user_va;
 
+		if (mr_check_range(work->frags[i].mr, work->frags[i].io_virt,
+				   work->frags[i].length))
+			goto deref;
+
+		user_va = rxe_odp_iova_to_va(work->frags[i].mr,
+					     work->frags[i].io_virt);
 		ret = rxe_odp_do_pagefault_and_lock(work->frags[i].mr,
-						    work->frags[i].io_virt,
+						    user_va,
 						    work->frags[i].length,
 						    work->pf_flags);
 		if (ret < 0) {
@@ -493,8 +510,14 @@ static int rxe_ib_prefetch_sg_list(struct ib_pd *ibpd,
 			return -EPERM;
 		}
 
+		if (mr_check_range(mr, sg_list[i].addr, sg_list[i].length)) {
+			rxe_put(mr);
+			return -EFAULT;
+		}
+
 		ret = rxe_odp_do_pagefault_and_lock(
-			mr, sg_list[i].addr, sg_list[i].length, pf_flags);
+			mr, rxe_odp_iova_to_va(mr, sg_list[i].addr),
+			sg_list[i].length, pf_flags);
 		if (ret < 0) {
 			rxe_dbg_mr(mr, "failed to prefetch the mr\n");
 			rxe_put(mr);

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

