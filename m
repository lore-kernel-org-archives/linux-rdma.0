Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768821;
	b=V230NoorhjKi3i7qRdRnTgDgLJz7XsczE9aCXc9dUI1cAKjAbFl3DMqPqLi1F8Q+r7+n
	 QVUIC3MLeq4zlPlslTm7auLBAKtlq3M3cI/XDmi9Y4a5HwxnXfv3fKtoGzYf50Ses2N5z
	 h4tDCDwHvve0CLCmiFWuQxu8K1KuGJvcRORTdOT5+QIJ82yNHzT5+n++w/JEXRRY0FW6D
	 3fgL9pOtrb9aL863EkdY1rzXcHyojnO35HBPUU1AncmtnqXhXwlNK0hvJeUfw89sf7EXB
	 hAMAf5dZS0MkAUsJoC9ktfuwNP4DLp+YDgN4XTXfaFzXCAc3HmQRnCzV05kjfu8PejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768821;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=9R51J08kp/z9BL/J071jiNRy9aWpdoibCCLFHCBTCQw=;
	b=14MdTM1LszLKtZOBGDw/xvi0GDm9e95tOJIucLed0bazyVqN+qJ+FgUr41K/9DVJi6NV
	 BSf3visOMcR4mMeOTnx4tqp94Fz8YYMVFM3KxGw8djFkRM45b8jHgjghldgsw6uFbcCUH
	 FyGFM80QZkAkofGMIGi6aP9aA74IUXbjHvGgbNeYUoGM8tlHTB7SfK50trBF1gFbcHFkJ
	 dPeQzr4Mw/DmYZktEaU2UXoGzMYB95aHb/o+agft409ZFmMUGKgR3pte0xbaJ7rOliydZ
	 zTx8ENJZ5pKArme2p5tbAtPYQyv4wmIJXmDdsn88PRH1E7H1WkZzu9WhjNJGO7nYJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=knvZ+d37;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C206606A325;
	Sun, 20 Dec 2026 12:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C206606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=knvZ+d37
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1797768795;
	bh=9R51J08kp/z9BL/J071jiNRy9aWpdoibCCLFHCBTCQw=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=knvZ+d37me7Wq9gsSR7isrt8egOhllr/CBQdabP6xCLDseFLWJWxnL+TcEFPzHuAM
	 gZpLfVjMvsBTYGBh5iI+070VZ26qvdQNeZ1PbSbxN0B4uA18xaaQlXwdrpGk1iGIH6
	 aoqgg2HHOBxGlmwQaZeNtEIHaREhvLWqHXMVJq/E=
X-QQ-mid: zesmtpgz9t1797768791t6985bfbb
X-QQ-Originating-IP: piCnLo/2jKhEa8SFH2VKQlt7p0udaVd9cEtrteVvqt8=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 20 Dec 2026 20:13:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17929647570165088141
EX-QQ-RecipientCnt: 6
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc v2] RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject
Date: Sun, 20 Dec 2026 20:12:56 +0800
Message-ID: <130365D408FB87E9+20261220121256.1723893-1-peiyang_he@smail.nju.edu.cn>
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
Feedback-ID: zesmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: M5aznPMtO1XHLcFpjDqB6DUM299QL/1bEz0+gBfxk+quDVjb5JVhUg68
	TbEhGhHTKMZ9QaUIkHjzYOGwVbvrx+Iz4SL38DAyBMQmI7VFxSjNUbyAMId4M6QHcYiHI4x
	rd395v5NnUYlh1LhQtsnQ6cxpZhpSMatlDvCWfGpcIfAJjG6sbwJ7nGS6vwsi1a9jnN3ajf
	q3xn4wl8FfIDmwfxv3F8JsAjZRvF109VG+JfIxISv/zUx/SXK+AIcDjLvlX4CCRauTOmqBL
	rmAYeUB2wzupaRLofFf2LdRPF8NKaWffi+O3Lq6ATTnFY6NifUHF68rEVhqXQK3heXfRhvB
	bkWDsTrr+zXEik6ug+QM32OtW/fENiJGhIHSCSu/eNe/xTwT14yrBRJWnDeuzH+4QiNIoq0
	yN7KWy839jHXjWX/5wvBkLVuOHD57ZxCMDDv0Ak4T7OvItDRg9f+TQpjsqaAZSrmMrMkEql
	bp52lolYAo52QGd7Qecl4+3yhTHdTcGVXFH2boA8hcu0dpvp+dQ20FyyaFwm7QEmMP0JhU1
	iAknc5a1Zuju9ofRitaeJiRl7tbO/sYs0QC5yBcpUWsGUPA5SbfczOOHJm8h8rLypbj8adz
	03zP3XXkFZqIZlx8nxelnkB/wSK4urA9VTLzNPNjB95g+u7cnaV6zI1xwHB7Zh6rGb46HLk
	S9vGKpUYjNskTupyFIVRi8wgaN4V8WOZ/VFBfdDS8B+nzf/8GtB2bATWjOze7eKXEtgp8IU
	qd7ohv1bZtLYYGXfgBZm+aEQSzGHmMPOD7AmVchxm2YFs7+LONSPRqpnrLU7t5aIf2egtQj
	JGrPSirhQjPbSQ2tyDW/HzeamaZX0xT+QWNYnTDSfCEoR+RhQTOY7OeeHLnA1/BFTSYcIk7
	YYtuYEZ2kBD9LAEVnYIR2DasK6zs3zIRVgSv3CxJhwfQvCoBg3mJ5NzLJTXiE1V+/hhaneo
	BsU8pWvns9T8pnwFofKka397ZEcwxWucuPkQta9kJycwmyZ6RxExK2z32I856XKrcwFG1nl
	TiDhYEkHdERu+edh2sR6vQZWng8bd/lBQ/px50Bg==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

iw_cm_accept() leaves cm_id_priv->state in IW_CM_STATE_CONN_RECV until
cm_conn_est_handler() asynchronously processes IW_CM_EVENT_ESTABLISHED,
and both iw_cm_accept() and iw_cm_reject() set IWCM_F_CONNECT_WAIT
before taking cm_id_priv->lock without checking whether an accept is
already in flight. A second iw_cm_accept() or a subsequent
iw_cm_reject() triggered from userspace (via ucma) before ESTABLISHED is
handled passes the state check and invokes the provider's iw_accept() or
iw_reject() on the already accepted connection. In siw, re-entering
siw_accept() or calling siw_reject() after the CEP has moved out of
SIW_EPSTATE_RECVD_MPAREQ drops two extra CEP references, causing
siw_qp_cm_drop() to free the CEP and then write cep->state, resulting in
a slab-use-after-free
(found by our research tool built on top of Syzkaller):

  BUG: KASAN: slab-use-after-free in siw_qp_cm_drop+0x589/0x630
  Write of size 4 at addr ffff88805a173cb8 by task siw-qp-cm-drop-/8235
  CPU: 1 UID: 0 PID: 8235 Comm: siw-qp-cm-drop- Not tainted 7.4.0-rc6-g292ac9b693fa #27 PREEMPT(full)
  Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Call Trace:
   <TASK>
   dump_stack_lvl+0x10e/0x1f0
   print_report+0xf7/0x610
   ? __virt_addr_valid+0x231/0x420
   ? siw_qp_cm_drop+0x589/0x630
   kasan_report+0xe4/0x120
   ? siw_qp_cm_drop+0x589/0x630
   siw_qp_cm_drop+0x589/0x630
   siw_qp_modify+0x181/0x1500
   siw_destroy_qp+0x1ec/0x4f0
   ? __pfx_siw_destroy_qp+0x10/0x10
   ? mark_held_locks+0x40/0x70
   ? _raw_spin_unlock_irqrestore+0x40/0x80
   ? rdma_counter_unbind_qp+0x190/0x220
   ib_destroy_qp_user+0x39e/0x620
   ? __pfx_ib_destroy_qp_user+0x10/0x10
   ? rcu_is_watching+0x13/0xc0
   ? ib_uverbs_detach_umcast+0x2a/0x240
   uverbs_free_qp+0x97/0x190
   destroy_hw_idr_uobject+0x90/0x150
   uverbs_destroy_uobject+0x1ac/0x8d0
   __uverbs_cleanup_ufile+0x1b7/0x430
   ? __pfx___uverbs_cleanup_ufile+0x10/0x10
   ? __pfx_down_write+0x10/0x10
   ? __pfx___fsnotify_parent+0x10/0x10
   uverbs_destroy_ufile_hw+0x90/0x2e0
   ? __pfx_ib_uverbs_close+0x10/0x10
   ib_uverbs_close+0x4f/0x290
   ? __pfx_ib_uverbs_close+0x10/0x10
   __fput+0x403/0xb80
   fput_close_sync+0x11d/0x250
   ? __pfx_fput_close_sync+0x10/0x10
   __x64_sys_close+0x90/0x120
   do_syscall_64+0x119/0x760
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  RIP: 0033:0x41cf54
  Code: d0 0f 05 48 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e fa 80 3d 0d 71 09 00 00 74 13 b8 03 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 3c c3 0f 1f 00 55 48 89 e5 48 83 ec 10 89 7d
  RSP: 002b:00007fffbc712338 EFLAGS: 00000202 ORIG_RAX: 0000000000000003
  RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 000000000041cf54
  RDX: 0000000000000000 RSI: 00007fffbc7121f0 RDI: 0000000000000007
  RBP: 00007fffbc712530 R08: 00007fffbc7121f0 R09: 0000000000000003
  R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000000
  R13: 0000000000000002 R14: 0000000000000101 R15: 0000000000000002
   </TASK>
  Allocated by task 13:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   __kasan_kmalloc+0xaa/0xb0
   __kmalloc_cache_noprof+0x317/0x700
   siw_cep_alloc+0x50/0x4c0
   siw_cm_work_handler+0x104e/0x3500
   process_one_work+0xae7/0x1df0
   worker_thread+0x64a/0xe80
   kthread+0x36f/0x490
   ret_from_fork+0x735/0xd60
   ret_from_fork_asm+0x1a/0x30
  Freed by task 8235:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x73/0x90
   kfree+0x301/0x6e0
   siw_cep_put+0x2d6/0x430
   siw_qp_cm_drop+0x222/0x630
   siw_qp_modify+0x181/0x1500
   siw_destroy_qp+0x1ec/0x4f0
   ib_destroy_qp_user+0x39e/0x620
   uverbs_free_qp+0x97/0x190
   destroy_hw_idr_uobject+0x90/0x150
   uverbs_destroy_uobject+0x1ac/0x8d0
   __uverbs_cleanup_ufile+0x1b7/0x430
   uverbs_destroy_ufile_hw+0x90/0x2e0
   ib_uverbs_close+0x4f/0x290
   __fput+0x403/0xb80
   fput_close_sync+0x11d/0x250
   __x64_sys_close+0x90/0x120
   do_syscall_64+0x119/0x760
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  The buggy address belongs to the object at ffff88805a173c00
   which belongs to the cache kmalloc-512 of size 512
  The buggy address is located 184 bytes inside of
   freed 512-byte region [ffff88805a173c00, ffff88805a173e00)
  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x5a170
  head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
  flags: 0x4fff00000000040(head|node=1|zone=1|lastcpupid=0x7ff)
  page_type: f5(slab)
  raw: 04fff00000000040 ffff888016441c80 dead000000000100 dead000000000122
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  head: 04fff00000000040 ffff888016441c80 dead000000000100 dead000000000122
  head: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  head: 04fff00000000002 ffffffffffffff01 00000000ffffffff 00000000ffffffff
  head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000004
  page dumped because: kasan: bad access detected
  page_owner tracks the page as allocated
  page last allocated via order 2, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 8235, tgid 8235 (siw-qp-cm-drop-), ts 150761255013
   post_alloc_hook+0xfc/0x120
   get_page_from_freelist+0x104e/0x2fb0
   __alloc_frozen_pages_noprof+0x2ad/0x31a0
   new_slab+0xbb/0x690
   refill_objects+0xe8/0x410
   __pcs_replace_empty_main+0x2da/0x650
   __kmalloc_noprof+0x699/0x860
   alloc_uobj+0xb6/0x320
   alloc_begin_fd_uobject+0x29/0x320
   rdma_alloc_begin_uobject+0xd5/0x140
   ib_uverbs_get_context+0x19d/0x3e0
   ib_uverbs_write+0xb90/0x1040
   vfs_write+0x2af/0x1040
   ksys_write+0x1fd/0x250
   do_syscall_64+0x119/0x760
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  page last free pid 1043 tgid 1043 ts 129785985836 stack trace:
   __free_frozen_pages+0x6fb/0x1060
   tlb_remove_table_rcu+0x325/0x590
   rcu_core+0x5e3/0x1220
   handle_softirqs+0x222/0xa30
   __irq_exit_rcu+0x178/0x220
   irq_exit_rcu+0xe/0x30
   sysvec_apic_timer_interrupt+0xa3/0xc0
   asm_sysvec_apic_timer_interrupt+0x1a/0x20
  Memory state around the buggy address:
   ffff88805a173b80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff88805a173c00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  >ffff88805a173c80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                          ^
   ffff88805a173d00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff88805a173d80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb

Although reproduced with siw, this bug resides in shared IWCM core code
and affects hardware iWARP drivers as well: cxgb4, erdma, irdma, and
qedr all rely on IWCM to ensure each inbound CONNECT_REQUEST is accepted
or rejected at most once (e.g. cxgb4 and erdma similarly over-put
endpoint references, qedr leaks a cm_id reference while over-putting the
endpoint, and irdma replaces cm_id->provider_data from struct
irdma_cm_node * to struct irdma_qp * on the first accept, causing type
confusion on re-entry). In addition, a duplicate iw_cm_accept() corrupts
IWCM core state before calling any provider by overwriting
cm_id_priv->qp (leaking the first QP reference) and resetting state to
IDLE on error.

Use test_and_set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags) under
cm_id_priv->lock in iw_cm_accept() and iw_cm_reject(), unlocking and
returning -EINVAL without clearing the flag if another
connect/accept/reject operation is already in progress. Since
rdma_accept() falls back to rdma_reject() on error, guarding both
functions prevents a rejected duplicate accept from calling the
provider's iw_reject().

Fixes: 922a8e9fb2e0 ("RDMA: iWARP Connection Manager.")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Changes in v2:
- Move test_and_set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags) under
  cm_id_priv->lock in iw_cm_accept() and iw_cm_reject()
  (suggested by Leon).

 drivers/infiniband/core/iwcm.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwcm.c
index 4b05867dad89..d4178ba13971 100644
--- a/drivers/infiniband/core/iwcm.c
+++ b/drivers/infiniband/core/iwcm.c
@@ -608,9 +608,12 @@ int iw_cm_reject(struct iw_cm_id *cm_id,
 	int ret;
 
 	cm_id_priv = container_of(cm_id, struct iwcm_id_private, id);
-	set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
 
 	spin_lock_irqsave(&cm_id_priv->lock, flags);
+	if (test_and_set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags)) {
+		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
+		return -EINVAL;
+	}
 	if (cm_id_priv->state != IW_CM_STATE_CONN_RECV) {
 		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
 		clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
@@ -646,9 +649,12 @@ int iw_cm_accept(struct iw_cm_id *cm_id,
 	int ret;
 
 	cm_id_priv = container_of(cm_id, struct iwcm_id_private, id);
-	set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
 
 	spin_lock_irqsave(&cm_id_priv->lock, flags);
+	if (test_and_set_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags)) {
+		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
+		return -EINVAL;
+	}
 	if (cm_id_priv->state != IW_CM_STATE_CONN_RECV) {
 		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
 		clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0
