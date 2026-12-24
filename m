Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111124;
	b=3CEb1Kl6aXa7nAFr4AASMrNxgbZwLZ+/6IX/cQrmyqepeSGRV/l/XrzaFbU7wFI7MnsN
	 IRCZFNS0WmR6VDi6sUbFXF9ZaQuTbZ1XlAjM7u+F+ZKCeWXvmepKajWwpYyfoyw994riv
	 NRHW4ZvQT2h1GHTM4yo0cx/4DbI22dLO2jUjc92qsOLV8+CbPRYKlaLJriIcvC9TVm3nM
	 03/lBoCCbKZ1+8x3sGxa/8EJWu6feyFn8RacKcoRYg14qgQ6qVHGd/CdgrO8MyMK3EWkk
	 tYcTUDSDl/oU48ATOevEV8N6cZIr2z96Lq05Np9CAwaYR2WBHPL+5cOKz54YXJCEBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111124;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FXi1pts/SNIfCnk5Nh6V13lFi4wk/C5D2zDrUHEghXs=;
	b=sbrFz8TpcKZm58wNiRNafCXy2X3VkZO95kDn5qxV8fdA3Pw5tmFiz1iB81ecU/DlCjdh
	 yCmI3PsLeV7DYnGHWMFCcyX1spUTmy/ZHv+7ISyjVWcnoGtz1cZV/rTRdOvSER7MvrDHx
	 853TpMfYo0gDm86fWR2sqzKvG7/pjCH/zc3QdPyt9oBTLvQsQHqR90f0jN1aD62QBrLir
	 cuOYhH1J7BXxlgteyrnsbfYy5fdzKxots2EBmfsyti1OW2tyU8io3kR2+p1qcV5Td4q9z
	 7Sw8WYBQGSFkT8PT4KBWmgqlvkoF6c1rm5LZQqfHGytLHrLY/9jOUQRInOYPHeL3bZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D698C606A321
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 11:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D698C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so3054320b6e.1
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 03:18:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111123; x=1798715923;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXi1pts/SNIfCnk5Nh6V13lFi4wk/C5D2zDrUHEghXs=;
        b=qCUFcKUksCaxvQ43B2ezfLbf7BZpAg3jMIa1uSwx34ThHc+H3k5qNOaTQEiIqBOgcZ
         u2KfBX/3jvp+yfJk91ZBwx167jGe1X4AgAJb+zhO7PlEHgHRXq8xPMqH5v3+IBBr2+Ns
         9QrjPggrFr7UHQhzvGy4wDAzFCyvdhPt0JsjJlo4JHqYtIsixqvaKImBtbPrRo/zazJL
         0LT/2pBfftaK8TWP363SZSuKuCV8/QOCo/YSEpJal8JUBDwX0Gz9FBa8NtO0ofbwADAI
         TfFu5kSU+CYKLTJ2esKN/k/wYP5sAGLeLYUnlZXKxt/E5OjBH69E5a0v+1qxl9f29qzc
         bM9w==
X-Forwarded-Encrypted: i=1; AL+hErFU0Lgx9spdWri/UyzYMtf+jewHMIhgsfdhZCyVk0eA84i7X8t/RUG3MGSLOpUEWkZG18/pv3G/Y017@vger.kernel.org
X-Gm-Message-State: AB4q+uGdqDp4fno1AblNNpVrkdpxhglpCXWkUzDiEfvodEtT2bR9t8BH
	pGjxdZeqmBGDnUsAS0kDNsx/M/G8Yn6IdmhOqq1WnPb8c6FqsHrk3b0B3KvD0lVhmPnQGLR+Qcf
	mvtsAfRlQq4CEHccqAk7gY7VWAKEc7VvsqFqv65tSmBZixO/UWkfec3mIzw0=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3084:b0:582:dcbc:e702 with SMTP id
 5614622812f47-5899cdbc388mr7621504b6e.37.1798111122887; Thu, 24 Dec 2026
 03:18:42 -0800 (PST)
Date: Thu, 24 Dec 2026 03:18:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cff92.53970c4d.2a0f3.0018.GAE@google.com>
Subject: [syzbot] [rdma?] KASAN: slab-use-after-free Read in ib_mad_post_receive_mads
From: syzbot <syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com>
To: dledford@redhat.com, hal@mellanox.com, hch@infradead.org, hch@lst.de, 
	ira.weiny@intel.com, jgg@ziepe.ca, leon@kernel.org, 
	linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	lirongqing@baidu.com, michael.bommarito@gmail.com, sagig@mellanox.com, 
	syzkaller-bugs@googlegroups.com, yaojiale02@163.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=10a79687580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b16324d7008ca785
dashboard link: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15a8a687580000

The issue was bisected by AI to:

commit d53e11fdf0538a972ad4f1e5ec315d3e35c1aae9
Author: Christoph Hellwig <hch@infradead.org>
Date:   Wed Jan 6 06:46:12 2016 +0000

    IB/mad: use CQ abstraction

reasoning:      https://syzkaller.appspot.com/ai_job?id=2c2d66a3-504a-4add-96a6-a7d628ddf0d9

AI-generated root cause summary:
In `drivers/infiniband/core/mad.c`, `ib_mad_port_close()` deletes
`port_priv->port_list` and immediately destroys and frees the MAD queue pairs
via `destroy_mad_qp()` (`ib_destroy_qp()`) before calling
`ib_free_cq(port_priv->cq)`, which is where `cancel_work_sync(&cq->work)`
cancels the CQ polling workqueue (`ib_cq_poll_work`). Meanwhile,
`ib_mad_recv_done()` (running in `ib_cq_poll_work` via `__ib_process_cq`) only
checks `list_empty_careful(&port_priv->port_list)` without synchronization at
function entry. If `ib_mad_recv_done()` passes that check before
`ib_mad_port_close()` deletes `port_list`, it can continue executing
concurrently and call `ib_mad_post_receive_mads()` -> `ib_post_recv(qp_info->qp,
...)` after `qp_info->qp` has already been freed by `destroy_mad_qp()`, causing
a slab use-after-free when dereferencing `qp->device->ops.post_recv`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=dc85416c4f95590b306a

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")

infiniband rxe_5685_0: ib_create_ah_from_wc error -ETIMEDOUT
==================================================================
BUG: KASAN: slab-use-after-free in ib_post_recv include/rdma/ib_verbs.h:4216 [inline]
BUG: KASAN: slab-use-after-free in ib_mad_post_receive_mads+0x671/0xdb0 drivers/infiniband/core/mad.c:3013
Read of size 8 at addr ffff888042584000 by task kworker/u5:1/4671

CPU: 0 UID: 0 PID: 4671 Comm: kworker/u5:1 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: ib-comp-unb-wq ib_cq_poll_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 ib_post_recv include/rdma/ib_verbs.h:4216 [inline]
 ib_mad_post_receive_mads+0x671/0xdb0 drivers/infiniband/core/mad.c:3013
 ib_mad_recv_done+0x2c90/0x3e60 drivers/infiniband/core/mad.c:2433
 __ib_process_cq+0x21d/0x5a0 drivers/infiniband/core/cq.c:110
 ib_cq_poll_work+0x51/0x150 drivers/infiniband/core/cq.c:183
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Allocated by task 5685:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:267 [inline]
 __do_kmalloc_node mm/slub.c:5601 [inline]
 __kmalloc_noprof+0x366/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 rdma_zalloc_obj include/rdma/ib_verbs.h:3123 [inline]
 create_qp+0xf5/0x7c0 drivers/infiniband/core/verbs.c:1286
 ib_create_qp_kernel+0xa1/0x300 drivers/infiniband/core/verbs.c:1428
 ib_create_qp include/rdma/ib_verbs.h:4095 [inline]
 create_mad_qp+0x1a8/0x390 drivers/infiniband/core/mad.c:3198
 ib_mad_port_open drivers/infiniband/core/mad.c:3280 [inline]
 ib_mad_init_device+0x957/0x2150 drivers/infiniband/core/mad.c:3372
 add_client_context+0x37c/0x7b0 drivers/infiniband/core/device.c:763
 enable_device_and_get+0x19c/0x3e0 drivers/infiniband/core/device.c:1384
 ib_register_device+0xe18/0x1110 drivers/infiniband/core/device.c:1512
 rxe_register_device+0x1e3/0x350 drivers/infiniband/sw/rxe/rxe_verbs.c:1559
 rxe_net_add+0x81/0x110 drivers/infiniband/sw/rxe/rxe_net.c:659
 rxe_newlink+0xf4/0x1c0 drivers/infiniband/sw/rxe/rxe.c:243
 nldev_newlink+0x5be/0x650 drivers/infiniband/core/nldev.c:1864
 rdma_nl_rcv_msg drivers/infiniband/core/netlink.c:-1 [inline]
 rdma_nl_rcv_skb drivers/infiniband/core/netlink.c:239 [inline]
 rdma_nl_rcv+0x6ef/0xa40 drivers/infiniband/core/netlink.c:259
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 5685:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kfree+0x1c7/0x650 mm/slub.c:7014
 ib_destroy_qp_user+0x4b7/0x5a0 drivers/infiniband/core/verbs.c:2204
 ib_destroy_qp include/rdma/ib_verbs.h:4158 [inline]
 destroy_mad_qp drivers/infiniband/core/mad.c:3220 [inline]
 ib_mad_port_close+0x225/0xaa0 drivers/infiniband/core/mad.c:3347
 ib_mad_remove_device+0x153/0x250 drivers/infiniband/core/mad.c:3419
 remove_client_context+0xb9/0x1e0 drivers/infiniband/core/device.c:818
 disable_device+0x12e/0x2e0 drivers/infiniband/core/device.c:1334
 __ib_unregister_device+0x2c9/0x400 drivers/infiniband/core/device.c:1580
 ib_unregister_device_and_put+0xb8/0xf0 drivers/infiniband/core/device.c:1645
 nldev_dellink+0x3a4/0x440 drivers/infiniband/core/nldev.c:1910
 rdma_nl_rcv_msg drivers/infiniband/core/netlink.c:-1 [inline]
 rdma_nl_rcv_skb drivers/infiniband/core/netlink.c:239 [inline]
 rdma_nl_rcv+0x6ef/0xa40 drivers/infiniband/core/netlink.c:259
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Last potentially related work creation:
 kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
 insert_work+0x3d/0x330 kernel/workqueue.c:2374
 __queue_work+0xec9/0x1440 kernel/workqueue.c:2568
 queue_work_on+0x106/0x1d0 kernel/workqueue.c:2621
 queue_work include/linux/workqueue.h:698 [inline]
 rxe_sched_task+0x1b9/0x290 drivers/infiniband/sw/rxe/rxe_task.c:253
 rxe_rcv_pkt drivers/infiniband/sw/rxe/rxe_recv.c:185 [inline]
 rxe_rcv+0xf03/0x16a0 drivers/infiniband/sw/rxe/rxe_recv.c:370
 rxe_udp_encap_recv+0x217/0x350 drivers/infiniband/sw/rxe/rxe_net.c:250
 udp_queue_rcv_one_skb+0xfc5/0x10e0 net/ipv4/udp.c:2461
 udp_unicast_rcv_skb+0x21a/0x3a0 net/ipv4/udp.c:2650
 udp_rcv+0xf2d/0x1e60 net/ipv4/udp.c:2727
 ip_protocol_deliver_rcu+0x30e/0x510 net/ipv4/ip_input.c:207
 ip_local_deliver_finish+0x3bb/0x6f0 net/ipv4/ip_input.c:247
 NF_HOOK+0x336/0x3c0 include/linux/netfilter.h:325
 NF_HOOK+0x336/0x3c0 include/linux/netfilter.h:325
 deliver_ptype_list_skb net/core/dev.c:2582 [inline]
 __netif_receive_skb_core+0x28ca/0x3120 net/core/dev.c:6457
 __netif_receive_skb_one_core net/core/dev.c:6502 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 process_backlog+0x727/0x18b0 net/core/dev.c:6968
 __napi_poll+0xaa/0x330 net/core/dev.c:8069
 napi_poll net/core/dev.c:8132 [inline]
 net_rx_action+0x61d/0xf50 net/core/dev.c:8289
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 do_softirq+0x77/0xd0 kernel/softirq.c:569
 __local_bh_enable_ip+0x100/0x140 kernel/softirq.c:473
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 rcu_read_unlock_bh include/linux/rcupdate.h:923 [inline]
 __dev_queue_xmit+0x1efb/0x3930 net/core/dev.c:5149
 packet_snd net/packet/af_packet.c:3176 [inline]
 packet_sendmsg+0x40bd/0x5350 net/packet/af_packet.c:3208
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Second to last potentially related work creation:
 kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
 insert_work+0x3d/0x330 kernel/workqueue.c:2374
 __queue_work+0xec9/0x1440 kernel/workqueue.c:2568
 queue_work_on+0x106/0x1d0 kernel/workqueue.c:2621
 queue_work include/linux/workqueue.h:698 [inline]
 rxe_sched_task+0x1b9/0x290 drivers/infiniband/sw/rxe/rxe_task.c:253
 rxe_rcv_pkt drivers/infiniband/sw/rxe/rxe_recv.c:185 [inline]
 rxe_rcv+0xf03/0x16a0 drivers/infiniband/sw/rxe/rxe_recv.c:370
 rxe_udp_encap_recv+0x217/0x350 drivers/infiniband/sw/rxe/rxe_net.c:250
 udp_queue_rcv_one_skb+0xfc5/0x10e0 net/ipv4/udp.c:2461
 udp_unicast_rcv_skb+0x21a/0x3a0 net/ipv4/udp.c:2650
 udp_rcv+0xf2d/0x1e60 net/ipv4/udp.c:2727
 ip_protocol_deliver_rcu+0x30e/0x510 net/ipv4/ip_input.c:207
 ip_local_deliver_finish+0x3bb/0x6f0 net/ipv4/ip_input.c:247
 NF_HOOK+0x336/0x3c0 include/linux/netfilter.h:325
 NF_HOOK+0x336/0x3c0 include/linux/netfilter.h:325
 deliver_ptype_list_skb net/core/dev.c:2582 [inline]
 __netif_receive_skb_core+0x28ca/0x3120 net/core/dev.c:6457
 __netif_receive_skb_one_core net/core/dev.c:6502 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 process_backlog+0x727/0x18b0 net/core/dev.c:6968
 __napi_poll+0xaa/0x330 net/core/dev.c:8069
 napi_poll net/core/dev.c:8132 [inline]
 net_rx_action+0x61d/0xf50 net/core/dev.c:8289
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 do_softirq+0x77/0xd0 kernel/softirq.c:569
 __local_bh_enable_ip+0x100/0x140 kernel/softirq.c:473
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 rcu_read_unlock_bh include/linux/rcupdate.h:923 [inline]
 __dev_queue_xmit+0x1efb/0x3930 net/core/dev.c:5149
 packet_snd net/packet/af_packet.c:3176 [inline]
 packet_sendmsg+0x40bd/0x5350 net/packet/af_packet.c:3208
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888042584000
 which belongs to the cache kmalloc-8k of size 8192
The buggy address is located 0 bytes inside of
 freed 8192-byte region [ffff888042584000, ffff888042586000)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x42580
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x4fff00000000040(head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000040 ffff88801c842280 dead000000000122 0000000000000000
raw: 0000000000000000 0000000000020002 00000000f5000000 0000000000000000
head: 04fff00000000040 ffff88801c842280 dead000000000122 0000000000000000
head: 0000000000000000 0000000000020002 00000000f5000000 0000000000000000
head: 04fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5685, tgid 5685 (syz-executor309), ts 183584748801
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1893
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1901
 get_page_from_freelist+0x2529/0x2570 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5577
 alloc_slab_page mm/slub.c:3432 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3547
 new_slab mm/slub.c:3598 [inline]
 refill_objects+0x339/0x3e0 mm/slub.c:7632
 refill_sheaf mm/slub.c:2962 [inline]
 __pcs_replace_empty_main+0x2d2/0x6c0 mm/slub.c:4871
 alloc_from_pcs mm/slub.c:4947 [inline]
 slab_alloc_node mm/slub.c:5081 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x47e/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 rdma_zalloc_obj include/rdma/ib_verbs.h:3123 [inline]
 create_qp+0xf5/0x7c0 drivers/infiniband/core/verbs.c:1286
 ib_create_qp_kernel+0xa1/0x300 drivers/infiniband/core/verbs.c:1428
 ib_create_qp include/rdma/ib_verbs.h:4095 [inline]
 create_mad_qp+0x1a8/0x390 drivers/infiniband/core/mad.c:3198
 ib_mad_port_open drivers/infiniband/core/mad.c:3280 [inline]
 ib_mad_init_device+0x957/0x2150 drivers/infiniband/core/mad.c:3372
 add_client_context+0x37c/0x7b0 drivers/infiniband/core/device.c:763
 enable_device_and_get+0x19c/0x3e0 drivers/infiniband/core/device.c:1384
 ib_register_device+0xe18/0x1110 drivers/infiniband/core/device.c:1512
 rxe_register_device+0x1e3/0x350 drivers/infiniband/sw/rxe/rxe_verbs.c:1559
page last free pid 5015 tgid 5015 ts 183489322646 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2991
 __slab_free+0x269/0x2c0 mm/slub.c:5996
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4769 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 kmem_cache_alloc_node_noprof+0x353/0x620 mm/slub.c:5165
 __alloc_skb+0x1d4/0x680 net/core/skbuff.c:726
 alloc_skb include/linux/skbuff.h:1398 [inline]
 alloc_skb_with_frags+0xcd/0x8e0 net/core/skbuff.c:7292
 sock_alloc_send_pskb+0xc69/0xd90 net/core/sock.c:3089
 unix_dgram_sendmsg+0x523/0x1890 net/unix/af_unix.c:2152
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 sock_write_iter+0x2de/0x3e0 net/socket.c:1267
 do_iter_readv_writev+0x612/0x8c0 fs/read_write.c:-1
 vfs_writev+0x33d/0x9a0 fs/read_write.c:1093
 do_writev+0x154/0x2e0 fs/read_write.c:1139
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89

Memory state around the buggy address:
 ffff888042583f00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888042583f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888042584000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff888042584080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888042584100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
