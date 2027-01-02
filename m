Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872693;
	b=MoK32FKkzN+Pc8jxGbx3Lk9qTcqSJELkZMzDwtIUEgrgB0HyydK82EsNLGwAvIJaVbyE
	 UxB0vpcMffIJANB2liEoaDckDR+ou/yLY4t0UGGmUtL+8K6viy2iyG5QD1U/my007bJ1O
	 4mjcKnze7atv/eNH5zGKcM0eH6d0VcJdmEvy1HTA6xBRAJIVSCqjJPySIO1pmIRY1rB6h
	 usU/5YryDXRwHTW0C4MXJuOrwvD/1xqeuHbLk43tSg8QfD+ZbpoAP+TOLmLH+fgpBez5c
	 Y4XqFdVwSHE1UX1zjt2TvSz+Qf0RgKqm9FSoxZbFoLnlOeT5Fm3xi1Qs75cJv+MSHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872693;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=syUJHnpPXQzq+h+NIbNFiDuZGr5lG8Az1AapjhZy6Rs=;
	b=uroP1PvmbMvemCWGaqE3j5sUQ9DNn0O0EBjTXLFtEmWMv47MKUfvDIH39NJwSK+REUn9
	 kfQIoBMmEbLBeI8sZU0Cq87BdNMIZ34Fr3SlnQ/d8kXrWhLcAU6zVZhh7IQYTYQmzXCyM
	 1Vc7kfArP5AMJcQAM2U/h1xUYCP/997lHTyu/6D3BGMVneXLU2ieLQhnc10cSSVhPa8bN
	 K3MWWBa4DceWR2OZnwiCJPomFjr1BcrAYGzaU8waHWZRgCyj02bsU//grFukKZmgg5vPq
	 k/9HrAgP/IldzDdONyjqZU+LL3juyKSYfsPvd0kbw3gpmLj7raDf7wTRoneeZkRkvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=MxvUDKWQ;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2202606A31F;
	Sat,  2 Jan 2027 06:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2202606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=MxvUDKWQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1798872652;
	bh=syUJHnpPXQzq+h+NIbNFiDuZGr5lG8Az1AapjhZy6Rs=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=MxvUDKWQIUIMQyulekCpAkqD03NAcRDj/9LW5ypoSsLAzfl9+kRMZTSd/BqAck1jL
	 en74IXAwIyPq4MkBLiF/fCyAYSBgNFiTrVCE7Dtr2AnnxVG7r7cOE2h6ye+R/1D8lZ
	 qK3DrHZsrwzycUuRBq1PrnX2a1A432HAHdpPSRGU=
X-QQ-mid: esmtpsz20t1798872649ta011fbe5
X-QQ-Originating-IP: TXHQAU1XSKUTdhiWZQQqHgVkzuCQJqaeNfGNVzX4WnI=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 02 Jan 2027 14:50:47 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 7592697823671834808
EX-QQ-RecipientCnt: 6
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [PATCH rdma-next] RDMA/rxe: Serialize rxe_modify_qp with a per-QP mutex
Date: Sat,  2 Jan 2027 14:50:40 +0800
Message-ID: <7AEBD68C77D6F923+20270102065040.2959362-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MecNH7wTdChILLhGMWk+zSOUDiecNbxXzQbobOZQfedythTzSoKTaE8/
	JRlD0nfMFhuaXtKa9UWzFYMt9QTD+9ezVXpJjCY4LygrTcPb4x8TA9atpSqIzCmMCT1xcE1
	2DgbmTkdm7vNrVD/9YV12HwsWrZ/vz0xaXkZHp6aZVdyCqMtOdrwrappCjWDJIPfSPCZVZa
	INfmaU/kEMKqD0JAxz/udrZjeQvJlIidjjSKrNkXa/cgqxfaJVknwgdfussnpmXqWASs1BF
	ErdK9jOasifI32LDau955L8SS4WITcpAzk3dTu+TfDPYZps3uNIi/HzkIbbKIj2FPGEPCkw
	2k0bp3Glac9Wme3hqlkogurnTsqN7deW8y4R8/+9mNZVPZvbEnAD/A5k+rCTVLWYTLawHfP
	m4dd4S0YuXbOJGSkr6oecACOS9jPjbl/+6JneFNOxneC+9R7qnHJX5LQ/lpLwlAtmUU/W0Q
	d10Y/Mz6vp7F0yF2dMOm5K/Rc+LxgWElr94lsDpHqbGr3XYtQBNjMg+mrwcUDc2il81S7Il
	SdqYm0y6P4HyLHUZZrzmqBchb4AXpQx5Bu+cCtF6ZXSxlDKl1oTNjcxPyiGLJkjCeGjEEX8
	l2Sl5hA2i0n6m2oNnozwmv/obEfS0I/J2r1RB2EB9e7oKZztipzjhwZw46TwVPPR/Ag1hEL
	74qXHg/mr5lZrF7P7w+xLOAZ0RKXrXj+Q7adamMg93jYoRfKLxX8J8O1pn0IXyfVY5xv832
	uBDF0hK50JAzylcphclDXhL2AW+e69FUU9nqtKzZPQD4Yq22UgFHUVJv3FxH21taU0s3X30
	7yFStC0W1TpwCEf3iuW8kUOYDK4lbMGppZ3cwc81n7aqRYDT7baBmiTSpYXYZO6tU4rxIhf
	zj2lGrtHnvm+1FNXPMa1MnCqhuDZwXdEXh+QubQrNv0JhyghUkWgBidhMXbtgxgXP0jkxEs
	SKWh2d4ullhDbYoLtvDZaQdjc/0MXV26Bcz7MFAOXfQzbuPDe/uCkZcO0onuwUZE3A6fKsF
	DruzbWgg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

ib_uverbs modify_qp() only acquires a shared read reference on the QP
uobject via uobj_get_obj_read(), and the IB midlayer does not serialize
calls to struct ib_device methods. Low-level drivers like rxe must
provide all synchronization required when concurrent calls operate on
the same object.

In rxe, rxe_modify_qp() and rxe_qp_from_attr() only hold qp->state_lock
briefly while checking and updating qp->attr.qp_state. Both
rxe_qp_reset() and the IB_QP_MAX_DEST_RD_ATOMIC handling run *without*
any mutual exclusion between concurrent rxe_modify_qp() callers.

Commit 6f7014237405 ("RDMA/rxe: Fix responder UAF on
IB_QP_MAX_DEST_RD_ATOMIC modify_qp") quiesces qp->recv_task around
free_rd_atomic_resources() and alloc_rd_atomic_resources() to serialize
against rxe_receiver(). However, rxe_disable_task() is not a mutex and
returns immediately when recv_task is already drained or not running.
Thus, when one modify_qp call transitions the QP to IB_QPS_RESET and
runs rxe_qp_reset() -> cleanup_rd_atomic_resources(), a concurrent call
updating IB_QP_MAX_DEST_RD_ATOMIC can pass rxe_disable_task() and call
free_rd_atomic_resources() to kfree(qp->resp.resources), causing a
slab-use-after-free write in free_rd_atomic_resource().

Found by Syzkaller fuzzing and reproduced on rdma/for-next with
a standalone PoC running concurrent IB_QPS_RESET and
IB_QP_MAX_DEST_RD_ATOMIC modify_qp threads:

  BUG: KASAN: slab-use-after-free in rxe_qp_from_attr+0x1f48/0x21e0
  Write of size 4 at addr ffff88801e099000 by task rxe-modify-qp-r/8235

  CPU: 0 UID: 0 PID: 8235 Comm: rxe-modify-qp-r Not tainted 7.4.0-rc2-00245-g3e89eb91d933 #9 PREEMPT(full)
  Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Call Trace:
   <TASK>
   dump_stack_lvl+0x10e/0x1f0
   print_report+0xf7/0x600
   ? __virt_addr_valid+0x231/0x420
   ? rxe_qp_from_attr+0x1f48/0x21e0
   kasan_report+0xe4/0x120
   ? rxe_qp_from_attr+0x1f48/0x21e0
   rxe_qp_from_attr+0x1f48/0x21e0
   rxe_modify_qp+0x1e7/0x540
   ib_security_modify_qp+0x228/0xfa0
   _ib_modify_qp+0x338/0xed0
   ? __pfx__ib_modify_qp+0x10/0x10
   ? __sanitizer_cov_trace_switch+0x54/0x90
   ? uverbs_try_lock_object+0x37/0x140
   ? rdma_lookup_get_uobject+0x1b2/0x520
   modify_qp+0x13cf/0x1940
   ? uverbs_request+0xe8/0x180
   ib_uverbs_modify_qp+0xd0/0x130
   ? __pfx_ib_uverbs_modify_qp+0x10/0x10
   ? __might_fault+0xc1/0x140
   ? __might_fault+0xc1/0x140
   ib_uverbs_write+0xb90/0x1040
   ? __pfx_ib_uverbs_write+0x10/0x10
   ? __fsnotify_parent+0x2b9/0xcf0
   ? security_file_permission+0x6e/0x1e0
   ? rw_verify_area+0xd4/0x6d0
   vfs_write+0x2af/0x1040
   ? __pfx_ib_uverbs_write+0x10/0x10
   ? lock_acquire+0x1cb/0x370
   ? __fget_files+0x39/0x3d0
   ? __pfx_vfs_write+0x10/0x10
   ? __fget_files+0x21a/0x3d0
   ? _raw_spin_unlock_irq+0x33/0x50
   ? __fget_files+0x224/0x3d0
   ksys_write+0x1fd/0x250
   ? __pfx_ksys_write+0x10/0x10
   do_syscall_64+0x119/0x760
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  RIP: 0033:0x423ecd
  Code: e5 48 83 ec 20 48 89 55 e8 48 89 75 f0 89 7d f8 e8 78 fe 02 00 48 8b 55 e8 48 8b 75 f0 41 89 c0 8b 7d f8 b8 01 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 33 44 89 c7 48 89 45 f8 e8 cf fe 02 00 48 8b
  RSP: 002b:00007f8ddf0b6f50 EFLAGS: 00000293 ORIG_RAX: 0000000000000001
  RAX: ffffffffffffffda RBX: 0000000000000078 RCX: 0000000000423ecd
  RDX: 0000000000000078 RSI: 00007f8ddf0b6f80 RDI: 0000000000000003
  RBP: 00007f8ddf0b6f70 R08: 0000000000000000 R09: 0000000000000003
  R10: 0000000000000008 R11: 0000000000000293 R12: 0000000000000000
  R13: 000000000049d618 R14: 000000000049b14e R15: 00007ffdc81f5fc0
   </TASK>

  Allocated by task 8236:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_kmalloc+0xaa/0xb0
   __kmalloc_noprof+0x368/0x860
   rxe_qp_from_attr+0x491/0x21e0
   rxe_modify_qp+0x1e7/0x540
   ib_security_modify_qp+0x228/0xfa0
   _ib_modify_qp+0x338/0xed0
   modify_qp+0x13cf/0x1940
   ib_uverbs_modify_qp+0xd0/0x130
   ib_uverbs_write+0xb90/0x1040
   vfs_write+0x2af/0x1040
   ksys_write+0x1fd/0x250
   do_syscall_64+0x119/0x760
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  The buggy address belongs to the object at ffff88801e099000
   which belongs to the cache kmalloc-256 of size 256
  The buggy address is located 0 bytes inside of
   freed 256-byte region [ffff88801e099000, ffff88801e099100)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1e098
  head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
  flags: 0xfff00000000040(head|node=0|zone=1|lastcpupid=0x7ff)
  page_type: f5(slab)
  raw: 00fff00000000040 ffff888016441b40 dead000000000100 dead000000000122
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  head: 00fff00000000040 ffff888016441b40 dead000000000100 dead000000000122
  head: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  head: 00fff00000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
  head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000002
  page dumped because: kasan: bad access detected
  page_owner tracks the page as allocated
  page last allocated via order 1, migratetype Unmovable, gfp_mask 0x252800(GFP_NOWAIT|__GFP_NORETRY|__GFP_COMP|__GFP_THISNODE), pid 4621, tgid 4621 ((udev-worker)), ts 90728551809
   post_alloc_hook+0xfc/0x120
   get_page_from_freelist+0x10a4/0x33c0
   __alloc_frozen_pages_noprof+0x7c1/0x3180
   new_slab+0xbb/0x690
   ___slab_alloc+0x652/0x880
   __kmalloc_flags_noprof+0x494/0x8f0
   alloc_slab_obj_exts+0x75/0x190
   __memcg_slab_post_alloc_hook+0x412/0x14b0
   __kmalloc_noprof+0x66f/0x860
   lsm_blob_alloc+0x6d/0x90
   security_prepare_creds+0x35/0x240
   prepare_creds+0x550/0x830
   selinux_lsm_setattr+0x2c3/0x8f0
   selinux_setprocattr+0x46/0x60
   security_setprocattr+0x14f/0x1a0
   proc_pid_attr_write+0x326/0x780
  page last free pid 25 tgid 25 ts 90699652299 stack trace:
   __free_frozen_pages+0x70b/0x1070
   rcu_core+0x5e3/0x1220
   handle_softirqs+0x222/0xa30
   run_ksoftirqd+0x3d/0x60
   smpboot_thread_fn+0x424/0xb90
   kthread+0x36f/0x490
   ret_from_fork+0x735/0xd60
   ret_from_fork_asm+0x1a/0x30

  Memory state around the buggy address:
   ffff88801e098f00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff88801e098f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff88801e099000: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                     ^
   ffff88801e099080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff88801e099100: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Add a per-QP mutex (qp->modify_lock), initialize it in rxe_qp_init_misc(),
destroy it in rxe_qp_do_cleanup(), and hold it across rxe_qp_from_attr()
and the subsequent qp->src_port update in rxe_modify_qp().
Other RDMA drivers already serialize modify_qp() with a per-QP lock,
for example mlx5 (qp->mutex), hns(hr_qp->mutex).

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
 drivers/infiniband/sw/rxe/rxe_qp.c    | 3 +++
 drivers/infiniband/sw/rxe/rxe_verbs.c | 3 +++
 drivers/infiniband/sw/rxe/rxe_verbs.h | 1 +
 3 files changed, 7 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_qp.c b/drivers/infiniband/sw/rxe/rxe_qp.c
index 7c095fe3b73c..74cc88023154 100644
--- a/drivers/infiniband/sw/rxe/rxe_qp.c
+++ b/drivers/infiniband/sw/rxe/rxe_qp.c
@@ -220,6 +220,7 @@ static void rxe_qp_init_misc(struct rxe_dev *rxe, struct rxe_qp *qp,
 	}
 
 	spin_lock_init(&qp->state_lock);
+	mutex_init(&qp->modify_lock);
 
 	spin_lock_init(&qp->sq.sq_lock);
 	spin_lock_init(&qp->rq.producer_lock);
@@ -939,6 +940,8 @@ static void rxe_qp_do_cleanup(struct work_struct *work)
 		kernel_sock_shutdown(qp->sk, SHUT_RDWR);
 		sock_release(qp->sk);
 	}
+
+	mutex_destroy(&qp->modify_lock);
 }
 
 /* called when the last reference to the qp is dropped */
diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.c b/drivers/infiniband/sw/rxe/rxe_verbs.c
index 8b591b75e659..75514b55ce62 100644
--- a/drivers/infiniband/sw/rxe/rxe_verbs.c
+++ b/drivers/infiniband/sw/rxe/rxe_verbs.c
@@ -618,8 +618,10 @@ static int rxe_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr,
 		goto err_out;
 	}
 
+	mutex_lock(&qp->modify_lock);
 	err = rxe_qp_from_attr(qp, attr, mask, udata);
 	if (err) {
+		mutex_unlock(&qp->modify_lock);
 		rxe_dbg_qp(qp, "modify qp failed, err = %d\n", err);
 		goto err_out;
 	}
@@ -628,6 +630,7 @@ static int rxe_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr,
 		qp->src_port = rdma_get_udp_sport(attr->ah_attr.grh.flow_label,
 						  qp->ibqp.qp_num,
 						  qp->attr.dest_qp_num);
+	mutex_unlock(&qp->modify_lock);
 
 	return 0;
 
diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/sw/rxe/rxe_verbs.h
index 3ab4a9aed286..4a92e57b63f7 100644
--- a/drivers/infiniband/sw/rxe/rxe_verbs.h
+++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
@@ -301,6 +301,7 @@ struct rxe_qp {
 	struct timer_list rnr_nak_timer;
 
 	spinlock_t		state_lock; /* guard requester and completer */
+	struct mutex		modify_lock; /* serialize modify_qp */
 
 	struct execute_work	cleanup_work;
 };

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.43.0
