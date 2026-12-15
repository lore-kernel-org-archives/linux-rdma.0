Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353179;
	b=qOyp+clUpwsteOxcjWC0mslUHdgMg/wA+Sh+8hg6MgSVyazZvhqcVR2msqVHnIIEo2Nu
	 C7gH4Zz32kuRHjYtuqXcjs4Zctz0AX0q7k4pgvcf3O2Q9gSI1ok+j6Wk+HANegsre07vp
	 T0NmCcmp9boOpmpu5QdRfaqxg33TPEaX2V/Sya7qaj01pEM5AkvnBde2inwZIYPH2wd4F
	 GgI4jnbrv9vIUlFCA3sYRJi/EGQSLCs8iwlaMU+JczhBXg3XdGaLM335ZLKUlVREF1Nuf
	 zVmpQi8ODvbICdpnKpG93Nwh1LB/Zj3oHCiGytq6NxqweuSCqQyX6HTFhWQLZImk1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z2pClR+keK3m6ODP3kyV+Na6AOzCY6h6iX8czpMvLJs=;
	b=fQk+Onl/7QRejZgS+PTzZu0xD99pzkS4i6CvtbniUOfJdfd4o6FTrmTEUrtbgvSkiIv3
	 IKod3DwWNVuKhy5Sa+vCOG/uJp2WpmONOoCgfvHuTc0MR+4U3pE6NT9ckVZvgCwYtP/6y
	 i3J4VXWlj1bxP7wg0JD3rRiX/6Md+o4lspDfGpjQuqJOwu6h6wad/Dl5fKMAEcTSospXR
	 HR69lgcvo9qMAA41yOC+MPnb1LnnVDj0JCdKGAbDdOh2s2OIk4rvYL7AIcqGl8DMkmXrB
	 rEXHykvxUHjXe5CQFe5ZiSGvSit1wuEVS2HQaD4GTQ4YhbjOBGRBFm8oJA9uWueLbiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiIpKzbr;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA11606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 16:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiIpKzbr
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so6364735ad.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 08:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353177; x=1797957977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z2pClR+keK3m6ODP3kyV+Na6AOzCY6h6iX8czpMvLJs=;
        b=YiIpKzbrOYCF+UoYN8ZE3/tWKw//AG5DOcCHKZ/Ip7HOd4bn7agP/v2/uf+iYNbCtX
         At/yabD2baIpGGzVsWB29q3cu4oL7j2/EZrx+LUIXBzTtFNqGY7d7+aV6wKZE3HMjfDR
         zGfq0LMbVYvfVK1NWworb5nuXS4lK4ZvWtOYm1vAZjWZjmBW0GHDTLKXixJxGrhcjpgW
         WnNhTm/7wYf/YKfwEAFuopxHjRZAV4HYztMnvdWPllsOKcN6skaOo7DpZexNnQ7NF4xD
         TedrylPLyPekpnWjYtZNrmf5eKa7RFbEqPCVU8i00bg/7yQcpNJnkkvG1hlvEOKRY6HG
         ZCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353177; x=1797957977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2pClR+keK3m6ODP3kyV+Na6AOzCY6h6iX8czpMvLJs=;
        b=w2ZGAFsx4FRRn7KWoWcKU4UKl21gxThme8F8njFHEFXL4o9hdt0UEDRQ2mCCpToi1W
         D9rw400EG0Ta2MMWSpP2TEUj94y/J4uWSLu+7IIvh9E/LsiNYnNxLbNuTFjwJe7UbvlO
         /JJBVFjhF7DZH2QHwJB7PP9XyI0C9+IK6XAuoaY4ID9xdU+tavnetZzLlH0g05mDRq69
         lL/O5KZQrnJHiyB5QN3LqZ50hOGIdJdF5LVzNUWzRd47gOzsVp8Yt0jGyG09AD6BnLoL
         zSeRBbJWm2za4pujqt2uVwv0gCbl0P4KypJH/2vGUeNjQefnRnm06a/IvfE3Ci/2CZ3I
         h/1w==
X-Gm-Message-State: AB4q+uFXZOR88XhCdw5/gnHZiJjkL1HL81rgOB4rocxa6pit0M0Ip7t3
	E7IlnE0nyuULiVq8R+GItZkTagKl6nWeq74+cElwYjC7GWZzLpsT08/G
X-Gm-Gg: AZFdTZesY79y2C4cB4fuujkYEgGC0mlHIKlO8c5ZzNzHNyUhhWRPFfhAvKX4QcUW98F
	4e4JoiuAknhco81jWQuMB1O49W9ic3oKGugqPbIUxh/p0ZNP2MGoPUqiLEX6NI8zw/EatAzr2lG
	0qTl/vqbmnrgrrzhVG4t0LjmV/vaIhwgoohgouFJmgjVIlyzXQMufxOBhROn814OMJq5z3djdom
	hK+i8Q71nh+sxNHGEMAnVpKUnTKkr/4M4A0Rqr+5jWGOgSxHKVXGwjxYzmhhu18KwxZP5bEc23S
	Wdqn/TpiE7sdiXrJvsxJFpUjP8zzO/5srEgadZ2gXVBiEQY/OWlP5+034Man/MtL7vpVE4Wy4Ul
	Pzi4UhPvOgUwt1HEo6UZ/2VQ3vGk2N30rna3TzkrhT4Lz0SEDfWEzPG8w/+4EjVrr5eSYSQWfLi
	e2sOi0gAWPhrCj/ofFnJxlvVxvvA5OoINKeBQqFwZpwUJjLDUu9H5dR7UI5tF0gnqmGbBYDZdUM
	2bGv+I3i/Jm51kzAZtP0VVJSx+SbrcBW2D5aNIAOukNK+ot7uH5mbC/V7B5vQfIXKuT98Jf4cbB
	/NsB7kVc+5pL3jq8IA==
X-Received: by 2002:a17:90b:5247:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b946189fe1mr67025a91.49.1797353177096;
        Tue, 15 Dec 2026 08:46:17 -0800 (PST)
Received: from dell ([188.253.117.187])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm5087859a91.10.2026.12.15.08.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:46:16 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] RDMA/bnxt_re: clear sq->swq pointer on error in bnxt_re_setup_qp_swqs()
Date: Wed, 16 Dec 2026 00:46:09 +0800
Message-ID: <20261215164609.262618-1-0xbeac@gmail.com>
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

In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
(!qplqp->is_user; user QPs return early at the top of the function), if
rq->swq allocation fails when !qplqp->srq after sq->swq has already been
allocated, the error path frees sq->swq via kfree(sq->swq) without
resetting sq->swq to NULL.

Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
the firmware QP and propagate the error back to bnxt_re_create_qp(),
whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
kfree(qp->sq.swq) a second time on the already-freed buffer.

Clear sq->swq to NULL after freeing it in bnxt_re_setup_qp_swqs() so
subsequent cleanup via bnxt_qplib_free_qp_res() is safe.

Fixes: 13f9a813eee5 ("RDMA/bnxt_re: Refactor bnxt_qplib_create_qp() function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Remove the trimmed KASAN snippet from the commit message and describe
  the double-free call path directly in prose, since the KASAN trace was
  captured with a synthetic QEMU out-of-tree test harness rather than on
  physical Broadcom RDMA hardware.
- Add full details of the QEMU fault-injection reproduction and the full
  KASAN report below the '---' line, as requested by Leon Romanovsky.

v1: https://lore.kernel.org/r/20261205145220.1712012-1-0xbeac@gmail.com

Testing:
This issue was found by code inspection and was NOT tested on physical
Broadcom RDMA hardware.

1. Compile-tested drivers/infiniband/hw/bnxt_re/qplib_fp.o with W=1 on
   x86_64 (CONFIG_INFINIBAND=y, CONFIG_INFINIBAND_BNXT_RE=y,
   CONFIG_KASAN=y): 0 warnings, 0 errors.
2. Exercised in an x86_64 KASAN QEMU guest (v7.4-rc5, CONFIG_FAILSLAB=y)
   using an out-of-tree test module (bnxt_re_swq_repro) that constructs
   a dummy bnxt_qplib_rcfw/qp context, calls bnxt_qplib_create_qp() with
   a kretprobe arming fail_nth=2 after CREATE_QP so sq->swq succeeds and
   rq->swq fails in bnxt_re_setup_qp_swqs(), and then calls
   bnxt_qplib_free_qp_res() (matching bnxt_re_create_qp()'s free_hwq
   unwind path).
   - Before fix: triggers the KASAN double-free below.
   - After fix: 10/10 iterations unwind cleanly with rc=-12,
     qp->sq.swq == NULL, and 0 KASAN, BUG, or WARNING diagnostics.

Full KASAN report from the QEMU out-of-tree test module (timestamps
stripped):

==================================================================
BUG: KASAN: double-free in bnxt_qplib_free_qp_res+0x5b/0x180
Free of addr ffff888012a67100 by task insmod/353

CPU: 3 UID: 0 PID: 353 Comm: insmod Tainted: G           O        7.4.0-rc5 #7 PREEMPT(lazy) 
Tainted: [O]=OOT_MODULE
Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0x97/0xe0
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 print_report+0x153/0x4c6
 ? __pfx__raw_spin_lock_irqsave+0x10/0x10
 ? vprintk_emit+0x1c0/0x490
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 kasan_report_invalid_free+0xa5/0xd0
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 check_slab_allocation+0xf8/0x130
 ? bnxt_qplib_free_qp_res+0x5b/0x180
 kfree+0x119/0x410
 bnxt_qplib_free_qp_res+0x5b/0x180
 run_single_iteration+0xdbb/0xf20 [bnxt_re_swq_repro]
 ? __pfx_run_single_iteration+0x10/0x10 [bnxt_re_swq_repro]
 ? __wake_up_klogd+0x78/0xb0
 ? __pfx_vprintk_emit+0x10/0x10
 ? __pfx_register_kprobe+0x10/0x10
 ? __pfx_repro_fw_complete_work+0x10/0x10 [bnxt_re_swq_repro]
 ? __pfx_delayed_work_timer_fn+0x10/0x10
 ? __pfx_register_kretprobe+0x10/0x10
 ? __pfx_init_module+0x10/0x10 [bnxt_re_swq_repro]
 bnxt_re_swq_repro_init+0x105/0xff0 [bnxt_re_swq_repro]
 do_one_initcall+0xb5/0x440
 ? __pfx_do_one_initcall+0x10/0x10
 ? __kmalloc_cache_noprof+0x15d/0x360
 ? kasan_unpoison+0x44/0x70
 do_init_module+0x27c/0x7a0
 ? __pfx_do_init_module+0x10/0x10
 ? __kasan_slab_free+0x57/0x80
 ? load_module+0x5725/0x5d90
 load_module+0x57a7/0x5d90
 ? __pfx_load_module+0x10/0x10
 ? kernel_read+0xce/0x220
 ? security_kernel_post_read_file+0x2b/0xb0
 ? kernel_read_file+0x416/0x980
 ? shmem_file_read_iter+0x590/0x920
 init_module_from_file+0x15c/0x180
 ? __pfx_init_module_from_file+0x10/0x10
 ? __pfx_shmem_file_read_iter+0x10/0x10
 ? security_file_permission+0x21/0x80
 ? _raw_spin_lock+0x7f/0xd0
 ? __pfx__raw_spin_lock+0x10/0x10
 ? __pfx_cred_has_capability.isra.0+0x10/0x10
 idempotent_init_module+0x21f/0x750
 ? __pfx_idempotent_init_module+0x10/0x10
 ? fdget+0x194/0x440
 __x64_sys_finit_module+0xba/0x120
 do_syscall_64+0xdc/0x4d0
 ? clear_bhb_loop+0x40/0x90
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2dc3fb84f9
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d e7 68 0d 00 f7 d8 64 89 01 48
RSP: 002b:00007fff698fdae8 EFLAGS: 00000246 ORIG_RAX: 0000000000000139
RAX: ffffffffffffffda RBX: 000055d8f374c4d0 RCX: 00007f2dc3fb84f9
RDX: 0000000000000000 RSI: 000055d8f374b2a0 RDI: 0000000000000003
RBP: 0000000000000000 R08: 0000000000000000 R09: 00007f2dc40965c0
R10: 0000000000000000 R11: 0000000000000246 R12: 000055d8f374b2a0
R13: 0000000000000000 R14: 000055d8f374b3d0 R15: 0000000000000003
 </TASK>

Allocated by task 353:
 kasan_save_stack+0x30/0x50
 kasan_save_track+0x14/0x40
 __kasan_kmalloc+0x7f/0x90
 __kmalloc_noprof+0x1a5/0x450
 bnxt_qplib_alloc_init_swq+0x59/0x260
 bnxt_re_setup_qp_swqs+0x68/0x120
 bnxt_qplib_create_qp+0x860/0x1580
 run_single_iteration+0xcff/0xf20 [bnxt_re_swq_repro]
 bnxt_re_swq_repro_init+0x105/0xff0 [bnxt_re_swq_repro]
 do_one_initcall+0xb5/0x440
 do_init_module+0x27c/0x7a0
 load_module+0x57a7/0x5d90
 init_module_from_file+0x15c/0x180
 idempotent_init_module+0x21f/0x750
 __x64_sys_finit_module+0xba/0x120
 do_syscall_64+0xdc/0x4d0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 353:
 kasan_save_stack+0x30/0x50
 kasan_save_track+0x14/0x40
 kasan_save_free_info+0x3b/0x60
 __kasan_slab_free+0x57/0x80
 kfree+0x162/0x410
 bnxt_re_setup_qp_swqs+0xf2/0x120
 bnxt_qplib_create_qp+0x860/0x1580
 run_single_iteration+0xcff/0xf20 [bnxt_re_swq_repro]
 bnxt_re_swq_repro_init+0x105/0xff0 [bnxt_re_swq_repro]
 do_one_initcall+0xb5/0x440
 do_init_module+0x27c/0x7a0
 load_module+0x57a7/0x5d90
 init_module_from_file+0x15c/0x180
 idempotent_init_module+0x21f/0x750
 __x64_sys_finit_module+0xba/0x120
 do_syscall_64+0xdc/0x4d0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888012a67100
 which belongs to the cache kmalloc-192 of size 192
The buggy address is located 0 bytes inside of
 192-byte region [ffff888012a67100, ffff888012a671c0)

 drivers/infiniband/hw/bnxt_re/qplib_fp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 5301e4f21..aee7407dc 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -832,6 +832,7 @@ static int bnxt_re_setup_qp_swqs(struct bnxt_qplib_qp *qplqp)
 	return 0;
 free_sq_swq:
 	kfree(sq->swq);
+	sq->swq = NULL;
 	return rc;
 }
 
-- 
2.53.0
