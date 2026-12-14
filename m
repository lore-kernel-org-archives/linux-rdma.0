Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248267;
	b=PtGK6SgwIWS3Rq9cxim7hBkmKXqdltG/azYrEjeTRLSWMdfFBz3PBHuw4u2qL+ppUn5g
	 N93U5iI/VQD7YGXxQdZKZcdkF5/nQ9oDeM0dU03qpV8mpKMZCm6HbxZgB8kUIAwXQpSRJ
	 m3M+/Oc3V4g1yn/WuGR8lK2Sbgtsw+x20sgauZ6tr2WDKMWcvSr5baRgFLNrLGRNCdI19
	 K+9HpyEeULMkHfqST5Brgasl1ZWwaY2rXFBfHZzmm/matGJs3Xt/eTx6TFBaYSKI+efqV
	 h8PHFGhjB33AMM/dHWBHnZae2ofn8bH5LzAhYn5S/QdLHGoRKb5k00E0htDkbn496PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248267;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Tij7pwF9FUuc73Rytves3wPlphdf8W53xXwPiu9dwEU=;
	b=xomMYqmDBZymKQF4eWojesZfrDPkiOOn9WUwXZiLZ8uNOeVsySXrA48M+Rm/8w6M3mIW
	 eUh6esnD3wTPEMFX9ZMHkMuMjB9RYdGaThzxFshxyX5l/LRrLxH0Jgdtwhdu957tumA/3
	 oI80tahvGJliEQykNckP07nZioa3DlEdbpxTV2iJJKoH84Rph3yQOsXG1J3ConOd1SDGL
	 n3v9h+24p5BYBJoEg2kVbV+Cb//LRox+vtB6xJbM6xSn5SzelHhgma+3V0u6DyQ54zZKv
	 aIaTAlBqQvS15IsaMfKU9NHGxRJos5COkCNwbRxWmFJQQfbfIo+OUFUaBthdI2vUs6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156DB606A68A
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 11:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156DB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so2028220fac.0
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 03:37:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248266; x=1797853066;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tij7pwF9FUuc73Rytves3wPlphdf8W53xXwPiu9dwEU=;
        b=aBGFhRUmvNzmabApldwdw59NbtHDB0lUZ0YU8gWPzNuV434dTJTRiNKv7THxzfmPap
         krAvCr+lCyulZvcR9OHPyXaEu73+dUUjino60d/v79x14rTS+h4WjddjrdPIATLi8oi1
         XkYRglZy4LtRVnzoNS+RVi7OqhhXG+xyG5BwQ6fSaGCZ1muoloXDjuoQ8UjXMRvtHGXY
         T5zlMa5lkjztCIAYo7DIa+S3SOrclO202nSJ4vjqqUniBPjfgYqgkoCqM1Gp8JtMJqjC
         AVU9dqqvJzdxetcm55zmIFW/FIntY+/uQG/w2em7p5SYji0Sq1ppLCknFfTgYCDMHB33
         FA1g==
X-Forwarded-Encrypted: i=1; AL+hErGEqSDw0qcYMKwQx87zOvMe+eNOcvnQjei6i/IqWEvqgPp0c5D6NpyYL/2HmUa3UWKX/6bp6lh2w1m+@vger.kernel.org
X-Gm-Message-State: APuU4Z9hC6Ux/4hsUg4It/+iGdZzDV/wxRa+Rytu5WnYVoi9H1zBLAnn
	9A0jqKOZVJZvQqOJzf/vf/VmcVz4uI+I3GJSFy7EfOO9IXEIg0WbeP7DEz9KpflDaTHhf8C6fmY
	+KbFC1rMWdf7D6s3kvTN0Dh+lpw6hXzInhGgAHiZMDArr1HrC3uNWKzU/10U=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:290d:b0:71c:5a4e:b0ec with SMTP id
 006d021491bc7-71c623b3a71mr5853349eaf.54.1797248266120; Mon, 14 Dec 2026
 03:37:46 -0800 (PST)
Date: Mon, 14 Dec 2026 03:37:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1fd50a.a1cee5ca.f58e.01f3.GAE@google.com>
Subject: [syzbot] [rdma?] WARNING in rxe_post_recv
From: syzbot <syzbot+011761c424a36ac49794@syzkaller.appspotmail.com>
To: dledford@redhat.com, hal@mellanox.com, hch@infradead.org, hch@lst.de, 
	ira.weiny@intel.com, jgg@ziepe.ca, leon@kernel.org, 
	linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, sagig@mellanox.com, 
	syzkaller-bugs@googlegroups.com, zyjzyj2000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    e844957d87c0 Merge tag 'nfsd-7.4-3' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=113db67d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=011761c424a36ac49794
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-e844957d.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/66c919921297/vmlinux-e844957d.xz
kernel image: https://storage.googleapis.com/syzbot-assets/500a52430f80/bzImage-e844957d.xz

The issue was bisected by AI to:

commit d53e11fdf0538a972ad4f1e5ec315d3e35c1aae9
Author: Christoph Hellwig <hch@infradead.org>
Date:   Wed Jan 6 06:46:12 2016 +0000

    IB/mad: use CQ abstraction

reasoning:      https://syzkaller.appspot.com/ai_job?id=aee131c9-5e77-4658-b42f-60d393c186df

AI-generated root cause summary:
`ib_mad_port_close()` in `drivers/infiniband/core/mad.c` destroys the MAD QPs
(`destroy_mad_qp()` -> `ib_destroy_qp()`) before cancelling the CQ completion
polling work (`ib_cq_poll_work` on `port_priv->cq->work`, which is only
cancelled later inside `ib_free_cq()`). Although `ib_mad_recv_done()` checks
`list_empty_careful(&port_priv->port_list)` at entry, an already-executing
callback on `ib_comp_unbound_wq` is not synchronized with
`list_del_init(&port_priv->port_list)` and can race with `destroy_mad_qp()`. As
a result, `ib_mad_recv_done()` -> `ib_mad_post_receive_mads()` ->
`ib_post_recv()` invokes `rxe_post_recv()` on a QP undergoing teardown
(`rxe_qp_do_cleanup()` has set `qp->valid = 0`), triggering
`WARN_ON_ONCE(!qp->valid)` or a use-after-free once `ib_destroy_qp_user()` frees
`qp`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=011761c424a36ac49794

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+011761c424a36ac49794@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")

Bluetooth: hci0: command tx timeout
Bluetooth: hci0: command tx timeout
------------[ cut here ]------------
!qp->valid
WARNING: drivers/infiniband/sw/rxe/rxe_verbs.c:1021 at rxe_post_recv+0x1fd/0x4d0 drivers/infiniband/sw/rxe/rxe_verbs.c:1021, CPU#0: kworker/u5:1/4667
Modules linked in:
CPU: 0 UID: 0 PID: 4667 Comm: kworker/u5:1 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: ib-comp-unb-wq ib_cq_poll_work
RIP: 0010:rxe_post_recv+0x1fd/0x4d0 drivers/infiniband/sw/rxe/rxe_verbs.c:1021
Code: 02 cc e8 56 d1 ad f8 4c 8b 3c 24 4c 89 f8 48 c1 e8 03 42 80 3c 30 00 74 08 4c 89 ff e8 7c cb 27 f9 4d 89 27 e9 44 ff ff ff 90 <0f> 0b 90 48 8d bb 50 0b 00 00 4c 89 fe e8 f1 71 f5 02 48 c7 c7 c0
RSP: 0018:ffffc9000f5ef670 EFLAGS: 00010046
RAX: ffffffff891b8ea7 RBX: ffff8880383b2000 RCX: 0000000000000000
RDX: ffff888040f8a580 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff52001ebdebc R12: ffffc9000f5ef7a0
R13: ffff8880383b23b0 R14: dffffc0000000000 R15: 0000000000000293
FS:  0000000000000000(0000) GS:ffff88808a9e0000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055d7b9893a3f CR3: 000000003f2db000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 ib_post_recv include/rdma/ib_verbs.h:4161 [inline]
 ib_mad_post_receive_mads+0x6ab/0xdb0 drivers/infiniband/core/mad.c:3013
 ib_mad_recv_done+0x2c90/0x3e60 drivers/infiniband/core/mad.c:2433
 __ib_process_cq+0x21d/0x5a0 drivers/infiniband/core/cq.c:110
 ib_cq_poll_work+0x51/0x150 drivers/infiniband/core/cq.c:183
 process_one_work kernel/workqueue.c:3507 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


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
