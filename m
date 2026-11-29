Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994267;
	b=fswEAMD5IIMomtpQN5mlsUbR39Tz9aS9ynt1i2XoJmns3Txmrlwt9ViEd8s7II30DNnq
	 zoIDb6lCsRoRn7odCj5phzdkUSjGiGGuNcY9OExjI73rk1aYvS3BZNzevJ+VCnNq6JPxn
	 PfjyFbjApo5SzyfhdABT5S7dWBlPvC8XqGccJMDrU4/9U8z2XEdjQ4AknHLtCPnCTT3p4
	 ASzP8E/N5rjxSgiEYNxdE3jwwfiOjXnw3Vxt84jYiRG/tN1USHFlVMBJsIUkBLTVwUWZr
	 IyM7Gz/4Wi6d/Jp/xBC63J3nommhMtqIFejT5hvsApkF3a+rm/X5HzwAOdNzcyaK1zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994267;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=o/IT1ZT32Pa1PUjSRWcOvyLhsAYwTxyLN15fH5gMLQk=;
	b=wdx5S7NeBlzuXWLY2QCx21W3XoH2Bv2KBQB+X8CqpD7/bcPfN6q38L33UwUeVi59VGnT
	 v5DC2zmN6X9/SLA+PxoXbltl6zOJQY+cYAc/d8ug45TeZ5dgXL8/gh0w4TKm/K9Knq0X8
	 MN+xdM5ODG1t3z8OPO+2olPtiBGacQlyvxBRzgXy10eFnsahBywrUneWso8OmgtmWfYDd
	 EtXL3R18saTfuMW4cWufszhv6mwxlfWiuVRpirlZZ/2hk6zyKQs04NM3OIU0BHCwxh5tE
	 FIN5e6+mgqS8pkCYwSKkzJc91rFDJX9YJvXqkj/cxpIFR/iuMcZb6FIoneckrbZVAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B59606A327
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 23:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8638cec661bso1386797a34.3
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 15:17:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994266; x=1796599066;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/IT1ZT32Pa1PUjSRWcOvyLhsAYwTxyLN15fH5gMLQk=;
        b=jqG9mZvcRETk5/1fnRLKmonVClDlfnyx3J3E/TODyZC5VUocCaNgzMa73/YBcZdRpv
         Vv1rtwaBijKN5AkessxCxA7u7E4BTzr2WAmJUOt22b8tDz6bz6TyVswFCzgYGVqhnYVD
         umqCD5ECngnPL2qyrZx2T61hMZOyrp6By6plruD9jB0zI9iByhSRpDCw8jwLBkmhAyjL
         eoda8rqb552db8qz86BBIkyhosYJhnb0YR3P1oZQcF7Izr2UPk+z7XiSEvE0sMWiTvjv
         mRiSBQFab85t+1Mubccp2n+2qLDOEEJFpVrAACCQrs6DwGCvzg64zHFe6CmLWTjZuKDY
         3aOQ==
X-Forwarded-Encrypted: i=1; AL+hErHYggRqg1nUoiE8xoetYloZQKVzhTeDo2va0tr416vcXy0cLlTskXUEdx898xl8o6i84PbAf3hYE6Vg@vger.kernel.org
X-Gm-Message-State: APuU4Z9DWL1Fb2PjmIYt1bpQYdk6cnHrCRPE/7Gv+6ezRdtQM19iX+3f
	SOYVdBtUgcYmw+/Q3SvWJoB9gEfNGiPrkonwFmwHxbisqUTtBfRQVZ7GcW6YYiv6HSsUTvw7NLi
	nCkjg9d+hXYz5w7idv24+ZPxa5N+Sws+/vgm0OqeqeN+9Tw/CdWLVkx2fSfc=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50ab:b0:4fa:8d48:3a6a with SMTP id
 5614622812f47-57a0a21202dmr33271579b6e.18.1795994266049; Sun, 29 Nov 2026
 15:17:46 -0800 (PST)
Date: Sun, 29 Nov 2026 15:17:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cb29a.c4dd33ab.25911d.002b.GAE@google.com>
Subject: [syzbot] [rds?] memory leak in rds_sendmsg
From: syzbot <syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com>
To: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rdma@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	rds-devel@oss.oracle.com, santosh.shilimkar@oracle.com, 
	sowmini.varadhan@oracle.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    7cd8495c0f16 Merge tag 'io_uring-7.4-20261127' of git://gi..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=130406bd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8025cb9d600652c3
dashboard link: https://syzkaller.appspot.com/bug?extid=b3f058b8e3b0d80d5bfb
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=162bc1d9580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=170406bd580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/65e3c2f2accb/disk-7cd8495c.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/bab7aacdf4c7/vmlinux-7cd8495c.xz
kernel image: https://storage.googleapis.com/syzbot-assets/267cdac798e7/bzImage-7cd8495c.xz

The issue was bisected by AI to:

commit 401910db4cd425899832a093539222b6174f92a2
Author: Sowmini Varadhan <sowmini.varadhan@oracle.com>
Date:   Tue Feb 27 17:52:43 2018 +0000

    rds: deliver zerocopy completion notification with data

reasoning:      https://syzkaller.appspot.com/ai_job?id=3aeb77a2-ddcd-480e-94a3-97a0c28d61ad

AI-generated root cause summary:
A struct rds_msg_zcopy_info object allocated in rds_message_zcopy_from_user()
can be leaked when an RDS socket is closed before all of its queued zerocopy
rds_message objects have been freed. rds_release() purges rs->rs_zcookie_queue
after rds_send_drop_to(), which removes messages from the socket and connection
queues but does not clear rm->m_rs or wait for transport references such as
cp->cp_xmit_rm to be dropped. When the last reference to the rds_message is
later released, rds_message_purge() unconditionally calls
rds_rm_zerocopy_callback(), inserting the rds_msg_zcopy_info into
rs->rs_zcookie_queue before calling sock_put() to drop the final socket
reference. Because rds_sock_destruct() does not purge rs->rs_zcookie_queue, the
socket is freed while the zcopy notification object remains linked in the
now-freed queue.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b3f058b8e3b0d80d5bfb

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 401910db4cd4 ("rds: deliver zerocopy completion notification with data")

BUG: memory leak
unreferenced object 0xffff88812a3e1880 (size 64):
  comm "syz.5.22", pid 5979, jiffies 4294947590
  hex dump (first 32 bytes):
    d8 2c fa 09 81 88 ff ff d8 2c fa 09 81 88 ff ff  .,.......,......
    01 00 00 00 42 00 00 00 00 00 00 00 00 00 00 00  ....B...........
  backtrace (crc cc362ab):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __kmalloc_cache_noprof+0x35f/0x3f0 mm/slub.c:5676
    _kmalloc_noprof include/linux/slab.h:991 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    rds_message_zcopy_from_user net/rds/message.c:456 [inline]
    rds_message_copy_from_user+0x219/0x4d0 net/rds/message.c:513
    rds_sendmsg+0x1486/0x1d00 net/rds/send.c:1338
    sock_sendmsg_nosec net/socket.c:800 [inline]
    __sock_sendmsg net/socket.c:818 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2713
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2770
    __sys_sendmsg+0xcd/0x140 net/socket.c:2802
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff8881274f96c0 (size 64):
  comm "syz.2.19", pid 6180, jiffies 4294947912
  hex dump (first 32 bytes):
    d8 1a 5b 03 81 88 ff ff d8 1a 5b 03 81 88 ff ff  ..[.......[.....
    01 00 00 00 42 00 00 00 00 00 00 00 00 00 00 00  ....B...........
  backtrace (crc fce564):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __kmalloc_cache_noprof+0x35f/0x3f0 mm/slub.c:5676
    _kmalloc_noprof include/linux/slab.h:991 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    rds_message_zcopy_from_user net/rds/message.c:456 [inline]
    rds_message_copy_from_user+0x219/0x4d0 net/rds/message.c:513
    rds_sendmsg+0x1486/0x1d00 net/rds/send.c:1338
    sock_sendmsg_nosec net/socket.c:800 [inline]
    __sock_sendmsg net/socket.c:818 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2713
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2770
    __sys_sendmsg+0xcd/0x140 net/socket.c:2802
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF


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
