Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914608;
	b=HuZghtzBOHHg1P70aufkCH61Fk+wFvN81nzBSEXTy6mRsb85bghwUR/UUJXRgpqa9bra
	 /jNaCvQQQwQYp1dO7ix9iXPXlaqOxECZvD8ZxL5bGGurxP0gDakPwZ7A82ytT95SdDJjk
	 XrMJ81w9346FanvXLU/LtrosXaur7RozJrDZBHzd3rMGi5zyutTPoW787JOwuU1c5piHl
	 2YYTshrFv8Qxsnf+toxg3YIUl/FobgR3QA91cJLb4JUcwb5f6nP1eEeME6/70A/Kz4l+L
	 kpq98ZFsBQa1QVW4SgoLvAbi7SrcQ6O57TvVs8ypPJ/lbAhQiMXFBsOJ4lQ8G/ziZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=38PVlqLEnZN9I5d2UHkC8+V3p7jXgW2l4rNT44kbRsc=;
	b=hu8bxuLiL3aRk/6Jx90eM1BJdoyC3mnisp4o1ADX+Innpez0Lg2O5weiQDuLhiq2agPp
	 ykEP7Ydl7Z11kn0cEPNghdJHlfXM4nOQwzxvi8Gu26ZKOhhMrjW55cswVi+EG/2Y8HUQY
	 cgBA/O33uljnoZ1+30iuPYHBlfWDm/9ebI7UNuYM5j6cVio/xp9CLRKB/ZcnqfooT4QZR
	 b6i1xsIi75fbN7jza6CjAolDB8xm+ntcFdNUGAZqGiIScAdsDD67FZr08RoHiL3TfoO3R
	 HJEUxJKLCI7eict/+8nLEXktZxnrLGLJxXeD9JO45ZvT4OMt/zgclbeqjnr98Sv1idA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgg0iwtW;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B51E606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 04:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B51E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgg0iwtW
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-924824cbf5eso8486026d6.0
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 20:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914607; x=1798519407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=38PVlqLEnZN9I5d2UHkC8+V3p7jXgW2l4rNT44kbRsc=;
        b=wgg0iwtWp6OFxs5k1w4mBHaguKF2q430uviRKTZZFeUiuEzCi2jURS9MsDU/qQVqlt
         3RLYL2DXmFHk7lMIHuB5VHBnsDqfZA7hKkxDdLyBzj3p5emdXfz7ykBy8TYhJ0zMjSZr
         0T+7VLB6eafGcqnFoLKirM+YYpIYkrgh4DGRWGnKVa0Pv3ii4JCWGdK8UYa6i4bxnno+
         zxemd9sO5AfCaC9fCp0MpLK1KIru8H9UAaVgfbWEulqQYhEXdq5260bFgAdnZk4vYhyW
         z3JAt7ox5TEdpcOHbrpe+YxEkGPAvy4eb7VrH4eqDJb2coTpTMJdrh9ObXY5+1OBzA9R
         106g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914607; x=1798519407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=38PVlqLEnZN9I5d2UHkC8+V3p7jXgW2l4rNT44kbRsc=;
        b=jMv71wQaW695k9bbKd51JoGKK/ohum58aHCG4RP3Mz4n7bpW4iNW4ITqCIm3A0z6zE
         NZk1yEAlVRuJJSaXradvCxKvxKxPXfXuLzOlgv7pbWxu0YMrgr8kfat3ikM9N2OQL99G
         +4i/oX/YclD82w1AyNd6DCN5XZzn5GGt1/G7JxupwiLpQMNs2TgBHwXzAOb95BI660mu
         JNvPUQuhspcUr73/IaOHmJn8Qd4vswfcCjPQfMppt9xjlm8gQTr+W3uunXWw0p49PM/b
         LPcQQMAqeXtCLoqUlz3pn/jH/AlLwimT3JuR2wEWsH7FXfnzHjb0nW59ROMKQUF8c88x
         MfKw==
X-Gm-Message-State: AB4q+uGzEs++I35ohKcW9spnUKlHITQaDrhlnyDeJET8PxasrCJNIYOk
	QJplbe12yXC6FI6gcumIH3iyoXipxEqkz/Y0EhZEAAkJI7laWSg0soHX
X-Gm-Gg: AZFdTZedDRj5ZXSGluF2OeSz1RoBrjy5YdyoEruYUFJf2PVW50E8fo1NVMJhx3Onxyv
	6ZneXtzBuHAlPJVQsEB1C1kpAx65LBb4a33KMYx4YwBs7Y2im0dJvPJqUN00wFX84SptSUj5qes
	ojEFQ2V2iiRzL/YOttEc603OneC540Atc2txMoIa7chzH282bATbImEQqZ++Ia/NuZIw20Exs9M
	b2PlS//Ir4hEdC82OK/EWlhdJ7sLyFqYs6iwmBTml7L2aWhtPGISVFxGNrsANdn/ZiRp1L82byI
	i6KAO41SlT9v6EYaD/deash/Y9hayn3cnKe47Y2WLudBZAYxTkJptlbepEnMnLD9ofQCuxiaMTg
	jgLfOBqvz66haFyxrz+9A4f8nW5eTRioBQPo3Rg7VQUSSAvcpZig2jQ3auzCnuulOWF8mZgK39D
	pw1ParCKgmF7QoGK3Xuv5Dg9qQyLhsYlhEJgWgjRLhRDZXYlHt1mg+WOG0BraCnqQj++jcaye9C
	Ga7clR0Z4DIPnr7y3oqeGZ05kcpoq/ibZRGq1e00e+zahRiTKhBBiTM70KxoLAWlKVZ4upmLLjo
	+rtmPfAHtHWPzRNF4+bjf7TtlzFvos1ZWjZjWZnQY97jNOmrKJmwOKit12oiXGUAvF+IFJOecS3
	zCED7VIdCt0pzrwgOoR95Kqat9xqZwAMg7B/TFXLS8BuxTOINCQEBAyVC0aoZ4J0sy6WhKLykLx
	/QPYFmP77NKuh45jx5LQ==
X-Received: by 2002:a05:6214:29e9:b0:924:9123:d289 with SMTP id 6a1803df08f44-9249fd99ba4mr18338266d6.6.1797914607291;
        Mon, 21 Dec 2026 20:43:27 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm70707256d6.5.2026.12.21.20.43.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 20:43:26 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in transmit work requests
Date: Mon, 21 Dec 2026 20:43:22 -0800
Message-Id: <20261222044323.48920-1-evanfengff@gmail.com>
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

siw_check_sgl_tx() leaves a zero-length SGE without a memory
reference, but siw_tx_hdt() still walks it and dereferences the
NULL pointer.

Pack validated nonzero SGEs with their memory references. Leave
all-zero lists unchanged so zero-byte messages retain their
existing transmit path.

A 2 MiB RDMA WRITE with a leading zero-length SGE produced:

[    6.027186] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000030
[    6.027233] Mem abort info:
[    6.027239]   ESR = 0x0000000096000004
[    6.027254]   EC = 0x25: DABT (current EL), IL = 32 bits
[    6.027266]   SET = 0, FnV = 0
[    6.027272]   EA = 0, S1PTW = 0
[    6.027282]   FSC = 0x04: level 0 translation fault
[    6.027295] Data abort info:
[    6.027303]   ISV = 0, ISS = 0x00000004, ISS2 = 0x00000000
[    6.027310]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[    6.027318]   GCS = 0, Overlay = 0, DirtyBit = 0
[    6.027360] user pgtable: 4k pages, 48-bit VAs, pgdp=000000004544d000
[    6.027392] [0000000000000030] pgd=0000000000000000, p4d=0000000000000000
[    6.027764] Internal error: Oops: 0000000096000004 [#1]  SMP
[    6.029064] CPU: 0 UID: 0 PID: 138 Comm: rping Not tainted 7.4.0-rc2 #31 PREEMPT(full)
[    6.029224] Hardware name: linux,dummy-virt (DT)
[    6.029376] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[    6.029490] pc : siw_tx_hdt+0x104/0x97c
[    6.029862] lr : siw_tx_hdt+0x74/0x97c
[    6.029928] sp : ffff80008063b6a0
[    6.029983] x29: ffff80008063ba20 x28: 0000000000000000 x27: 0000000000000594
[    6.030297] x26: ffff000007492298 x25: ffff000007492298 x24: ffff000007492210
[    6.030473] x23: 0000000000000000 x22: 0000000000001000 x21: 0000000000000001
[    6.030584] x20: ffff80008063b778 x19: 0000000000000000 x18: 0000000000000000
[    6.030681] x17: 0000000000000000 x16: 0000000000000000 x15: 0000ab127e800aa0
[    6.030802] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
[    6.030903] x11: ffff000007492280 x10: ffff000007708588 x9 : 0000000000000000
[    6.031017] x8 : 0000000000000000 x7 : ffff000007492210 x6 : ffff000007492280
[    6.031112] x5 : 0000000000000040 x4 : 0000000000000000 x3 : 0000000000000000
[    6.031205] x2 : ffff000007492280 x1 : 0000ff47f2e00000 x0 : 0000000000000000
[    6.031361] Call trace:
[    6.031493]  siw_tx_hdt+0x104/0x97c (P)
[    6.031619]  siw_qp_sq_process+0x330/0xa94
[    6.031696]  siw_post_send+0x1b4/0x4ac
[    6.031767]  ib_uverbs_post_send+0x644/0x6c4
[    6.031829]  ib_uverbs_write+0x368/0x4c4
[    6.031886]  vfs_write+0xd4/0x43c
[    6.031939]  ksys_write+0xec/0x108
[    6.031996]  __arm64_sys_write+0x18/0x24
[    6.032052]  invoke_syscall+0x54/0x108
[    6.032108]  el0_svc_common.constprop.0+0x40/0xe0
[    6.032175]  do_el0_svc+0x1c/0x28
[    6.032230]  el0_svc+0x38/0x1d0
[    6.032283]  el0t_64_sync_handler+0xa0/0xe4
[    6.032346]  el0t_64_sync+0x198/0x19c
[    6.032519] Code: f9401be0 8b204c40 f9403c00 f90013e0 (f9401800)
[    6.032828] ---[ end trace 0000000000000000 ]---
[    6.033103] Kernel panic - not syncing: Oops: Fatal exception
[    6.033289] SMP: stopping secondary CPUs
[    6.033776] Kernel Offset: 0x2dd7ef200000 from 0xffff800080000000
[    6.033925] PHYS_OFFSET: 0xfff1000040000000
[    6.034023] CPU features: 0x0,40000002,013c0020,00100000,0800821b
[    6.034128] Memory Limit: none

Fixes: b9be6f18cf9e ("rdma/siw: transmit path")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
QEMU: a leading zero-length SGE caused a kernel NULL dereference; fixed WRITE and zero-copy paths passed.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/sw/siw/siw_qp_tx.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 2675bc0b2019..7190182f644c 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -763,7 +763,7 @@ static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
 			    enum ib_access_flags perms)
 {
 	struct siw_sge *sge = &wqe->sqe.sge[0];
-	int i, len, num_sge = wqe->sqe.num_sge;
+	int i, j = 0, len, num_sge = wqe->sqe.num_sge;
 
 	if (unlikely(num_sge > SIW_MAX_SGE))
 		return -EINVAL;
@@ -772,15 +772,24 @@ static int siw_check_sgl_tx(struct ib_pd *pd, struct siw_wqe *wqe,
 		/*
 		 * rdma verbs: do not check stag for a zero length sge
 		 */
-		if (sge->length) {
-			int rv = siw_check_sge(pd, sge, &wqe->mem[i], perms, 0,
-					       sge->length);
+		int rv;
 
-			if (unlikely(rv != E_ACCESS_OK))
-				return rv;
+		if (!sge->length)
+			continue;
+		rv = siw_check_sge(pd, sge, &wqe->mem[i], perms, 0,
+				   sge->length);
+		if (unlikely(rv != E_ACCESS_OK))
+			return rv;
+		if (i != j) {
+			wqe->sqe.sge[j] = *sge;
+			wqe->mem[j] = wqe->mem[i];
+			wqe->mem[i] = NULL;
 		}
+		j++;
 		len += sge->length;
 	}
+	if (j)
+		wqe->sqe.num_sge = j;
 	return len;
 }
 

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

