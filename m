Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482441;
	b=THg7ZTJ9ntPrOiudaUreP7+LZcE8R35AukBYEC6GHwQ8Z0axoeZyQhrnBW/7vGVfN5d4
	 eOEmt7WuiF0jKrCJw+cyr70kNqLcDZYT8rhgc3aZ3mzo3X1gthx+TKSA+PLC1VVKQEO+a
	 pt5DPLuDslYgrwAP0XGjoKXxff+zmfTwgY1VP8GM2uFXBMWAN4fBDd1oQyOIfKLojDSle
	 zUuEtcKD2DqzdDMirqbnFrzhIFQ2v23P/GpClifzTG47eD4sur5ySgbxGh+F0Qn7nGvxv
	 s2OJ1pOxwW2LT3KhmOW2w3pWFoHYrOU1HkTfn/XyK+aXQKobGPcqUZPzwL/8Aqm7Cyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482441;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Nuxv/gFto4bdt+D9ttNcI/Z47lyCoAxADvgF/L/s0Ic=;
	b=gIs7MdUhWAs6uQVPc3L2/WyQPgTV3+Pflnk/XVJ6MNzlx1UiINDlp8+WeG0NDWLRK71k
	 Xk0M7uWH0H9d/12cIRHH1bj/jLynPEowXU/ovndbrKDnu8I4sssnXIn7sCruNKyyNsj9R
	 KbH+QDeLv+CMUADxvK0gkEDRWPX406d59YRaZbD7XPxFeNIyFYDsnqNSXmY709PCVnOhP
	 UeQvkHtrHeRF7WKvL8tE2PrSGyad5rqp3r89TkoT6OgWI7TWzoT/2cPMovf4Wh8wxjTFH
	 dNNkf2V3Tol+kVdpLa9DqWmJbfOqHDxllV3f8hVeOKCh//DclJaDpoim8Mxmd44jVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=sH6zkB3y;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C31606A31D;
	Thu, 17 Dec 2026 04:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=sH6zkB3y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1797482407;
	bh=Nuxv/gFto4bdt+D9ttNcI/Z47lyCoAxADvgF/L/s0Ic=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=sH6zkB3yDwioHyxeG7u98Hfgse+foE44/55apnDhcI45Fc3cevAiJKaH8LuN0gdGa
	 Z+U3qJahdaTLMlp8piQ/ShS7vwpaYK9iH7yVCLXjpE85/ELz2c5sOph/ltfEHQ00aJ
	 yaFXnZ39jOWsjkU3CqqBCCnEPzqVwPKtYSx6VJ04=
X-QQ-mid: esmtpsz20t1797482405t22e76210
X-QQ-Originating-IP: 21xd8TxEFOl30DeL/6GSMYH7Fr40S1b+0R/f4RQc3nY=
Received: from [127.0.0.1] ( [124.70.231.98])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 12:40:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17857937753528274443
Message-ID: <E0A94B0ECACDD98A+11e22eef-e784-4317-ba20-e92128b08eeb@smail.nju.edu.cn>
Date: Thu, 17 Dec 2026 12:40:03 +0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 rdma-rc] RDMA/ucma: free a queued CONNECT_REQUEST with
 its new context
To: Jason Gunthorpe <jgg@ziepe.ca>,
 Yuehong Wu <wuyuehong@cmss.chinamobile.com>
Cc: linux-rdma@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261112-ucma-conn-req-ctx-v2-1-yuehongwu@cmss.chinamobile.com>
 <20261115001633.GG2532299@ziepe.ca>
Content-Language: en-US
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
Autocrypt: addr=peiyang_he@smail.nju.edu.cn; keydata=
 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
 Jf2f8FkzVjySi3JGfg==
In-Reply-To: <20261115001633.GG2532299@ziepe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: M5aCtjAndv5OW5XZ88fwTcBnHs8xEwW9CKfNoCx9WcVLC+LJ7VAvbwa/
	AgTCk77VGibouoBwfspzpDJFPzWhDJ1zEvyU411/NjeQAX6JXPZNRgQFxf1qO3Pqm3zkM9X
	xotudZZeybpZOcOHu0OFJGO2JU+DMn5S5xdaFKrkv/Owgihn8iQZOtvSRNDB51lNcLd+EJQ
	iKPl58Mh5aDCYTP70G02wX/4Iq7oyNj5dwjoqqnZjw3lOQ7N0fUEEtvWQn0ablB1YTUoPIF
	TN4MqV3S2zTXa6fDnoFDl7DedBV+fJhV3xBpMGkwXvIza08gKFXrylmMbpa2zkOD9LoefTK
	NmpwHWMBYU1sInQVjPBRWurQY31oEi8gAmbJHe+tTlr3kCt21xCuAzGSH7WBjxUObmdyG3n
	QQLaYErdt6SMyBGLG4FkAILtDSU5g/QuP0jrHhDyTdyoCohZW082aHzNNikZkPlwxbg2zWz
	7cvak6PEd10YqeIsXSUmk8pNDYqGYOguysbRNeK+aspS970H6UQfkoutUAk7oevEzx+3kdr
	OYslC8Xt1irsyel43K8dG3luu55G/uQGADtihb0CrpBoSmW0j15pr8g733I8OQ1JlrYAcmH
	t0igDT/VA0DHRXUzqMhcqSS/TO2YMy5J13zgCRC/O8K7iOVrS0ENDGdQullWpYAhtTgKukW
	5tgwDWSLHmCgKV57MsCV3TkcOdl0hPWU8EYdlE9Y1ihMim+ttfbGG0qTDcfsZoaAjX2qaDn
	jBri694kOmRJPKpXe7sjDvzXLH0vIKb1n+lV7VayiYAeZwhDJFGe7o+dwgFKRlWOy2QLvHM
	2HrYw0tEstpKMPu+tIqD7wpLdUiz9FqCr9s6Cf7jtOqo3F4UnXy+kOMGuhEi6unAOHPp92s
	GERAf61UsnboDGBI7868pYfr1kmYjWFSmT6WX3VOfBd/O/Q9mJv8ZtKYyQN0TGodscFMVGU
	JQqDNiuZVOPiiLTvEZLPFQhrhHcwJEz7zuaQn6RqWIaMXU/TbtEg690lXRpUX7RjSLiB4hG
	BdrypJTxe23L+U5NRuiGxPMiolkjY=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

On 2026/11/15 08:16, Jason Gunthorpe wrote:
> On Thu, Nov 12, 2026 at 09:42:00AM +0800, Yuehong Wu wrote:
>> --- a/drivers/infiniband/core/ucma.c
>> +++ b/drivers/infiniband/core/ucma.c
>> @@ -534,8 +534,25 @@ static int ucma_cleanup_ctx_events(struct ucma_context *ctx)
>>  	/* Cleanup events not yet reported to the user.*/
>>  	mutex_lock(&ctx->file->mut);
>>  	list_for_each_entry_safe(uevent, tmp, &ctx->file->event_list, list) {
>> -		if (uevent->ctx != ctx)
>> +		/*
>> +		 * A CONNECT_REQUEST that has not been delivered to user
>> +		 * space is queued on the listening context but stores a
>> +		 * pointer to the new connection context.  The new context is
>> +		 * live in ctx_table before the event is queued, so it can be
>> +		 * destroyed before the event is fetched; the event can then
>> +		 * no longer be acted upon.  Drop it instead of leaving a
>> +		 * dangling conn_req_ctx in the event list.
>> +		 */
>> +		if (uevent->ctx != ctx) {
>> +			if (uevent->resp.event == RDMA_CM_EVENT_CONNECT_REQUEST &&
>> +			    uevent->conn_req_ctx == ctx) {
>> +				list_del(&uevent->list);
>> +				/* Return the slot taken for this request. */
>> +				atomic_inc(&uevent->ctx->backlog);
>> +				kfree(uevent);
>> +			}
> 
> The seems like it defeats the cleanup process, or moves the race
> around.
> 
> I would expect the solution to this problem to hold some kind of
> reference while the uevent is alive.
> 
> Or perhaps blocking ucma_destory_id while the event still exists.

Hello Jason and Yuehong,

Just for your reference, we hit this exact same UAF
(slab-use-after-free read of uevent->conn_req_ctx->id in ucma_cleanup_ctx_events())
when fuzzing the siw driver with a different path:

==================================================================
BUG: KASAN: slab-use-after-free in ucma_cleanup_ctx_events drivers/infiniband/core/ucma.c:541 [inline]
BUG: KASAN: slab-use-after-free in ucma_destroy_private_ctx+0x6df/0xc70 drivers/infiniband/core/ucma.c:587
Read of size 4 at addr ffff888061a45000 by task syz.0.420/10056

CPU: 1 UID: 0 PID: 10056 Comm: syz.0.420 Not tainted 7.1.0 #15 PREEMPT(full) 
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 ucma_cleanup_ctx_events drivers/infiniband/core/ucma.c:541 [inline]
 ucma_destroy_private_ctx+0x6df/0xc70 drivers/infiniband/core/ucma.c:587
 ucma_close+0x147/0x1e0 drivers/infiniband/core/ucma.c:1921
 __fput+0x41d/0xa60 fs/file_table.c:510
 task_work_run+0x1de/0x270 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:67 [inline]
 exit_to_user_mode_loop+0xf3/0x4f0 kernel/entry/common.c:98
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:318 [inline]
 do_syscall_64+0x33e/0x560 arch/x86/entry/syscall_64.c:100
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f53db9a648d
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 b0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fff66a3a388 EFLAGS: 00000246 ORIG_RAX: 00000000000001b4
RAX: 0000000000000000 RBX: 00007fff66a3a458 RCX: 00007f53db9a648d
RDX: 0000000000000000 RSI: 000000000000001e RDI: 0000000000000003
RBP: 00007f53dbc27da0 R08: 0000000000000001 R09: 0000001e00000000
R10: 0000001b31b20000 R11: 0000000000000246 R12: 00007f53dbc25fac
R13: 00007f53dbc25fa0 R14: 0000000000031725 R15: 0000000000031696
 </TASK>

Allocated by task 12:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
 poison_kmalloc_redzone mm/kasan/common.c:398 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:415
 kasan_kmalloc include/linux/kasan.h:263 [inline]
 __kmalloc_cache_noprof+0x33b/0x680 mm/slub.c:5420
 kmalloc_noprof include/linux/slab.h:950 [inline]
 kzalloc_noprof include/linux/slab.h:1188 [inline]
 ucma_alloc_ctx+0x53/0x340 drivers/infiniband/core/ucma.c:198
 ucma_connect_event_handler drivers/infiniband/core/ucma.c:311 [inline]
 ucma_event_handler+0x2b6/0x9a0 drivers/infiniband/core/ucma.c:346
 cma_cm_event_handler+0xb1/0x2d0 drivers/infiniband/core/cma.c:2181
 iw_conn_req_handler+0xa9d/0xd40 drivers/infiniband/core/cma.c:2640
 cm_conn_req_handler drivers/infiniband/core/iwcm.c:827 [inline]
 process_event drivers/infiniband/core/iwcm.c:984 [inline]
 cm_work_handler+0xc4a/0xeb0 drivers/infiniband/core/iwcm.c:1028
 process_one_work kernel/workqueue.c:3314 [inline]
 process_scheduled_works+0xa93/0x14e0 kernel/workqueue.c:3397
 worker_thread+0x932/0xe20 kernel/workqueue.c:3478
 kthread+0x38d/0x480 kernel/kthread.c:436
 ret_from_fork+0x519/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Freed by task 10056:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3e/0x80 mm/kasan/common.c:78
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:584
 poison_slab_object mm/kasan/common.c:253 [inline]
 __kasan_slab_free+0x5c/0x80 mm/kasan/common.c:285
 kasan_slab_free include/linux/kasan.h:235 [inline]
 slab_free_hook mm/slub.c:2689 [inline]
 slab_free mm/slub.c:6251 [inline]
 kfree+0x1ca/0x640 mm/slub.c:6566
 ucma_destroy_private_ctx+0xb7f/0xc70 drivers/infiniband/core/ucma.c:593
 ucma_close+0x147/0x1e0 drivers/infiniband/core/ucma.c:1921
 __fput+0x41d/0xa60 fs/file_table.c:510
 task_work_run+0x1de/0x270 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:67 [inline]
 exit_to_user_mode_loop+0xf3/0x4f0 kernel/entry/common.c:98
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:318 [inline]
 do_syscall_64+0x33e/0x560 arch/x86/entry/syscall_64.c:100
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888061a45000
 which belongs to the cache kmalloc-512 of size 512
The buggy address is located 0 bytes inside of
 freed 512-byte region [ffff888061a45000, ffff888061a45200)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x61a44
head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x4fff00000000040(head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000040 ffff888015841c80 dead000000000100 dead000000000122
raw: 0000000000000000 0000000800100010 00000000f5000000 0000000000000000
head: 04fff00000000040 ffff888015841c80 dead000000000100 dead000000000122
head: 0000000000000000 0000000800100010 00000000f5000000 0000000000000000
head: 04fff00000000002 ffffffffffffff01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000004
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 2, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 12, tgid 12 (kworker/u8:0), ts 202510191156, free_ts 201995832577
 set_page_owner include/linux/page_owner.h:32 [inline]
 post_alloc_hook+0x250/0x2a0 mm/page_alloc.c:1853
 prep_new_page mm/page_alloc.c:1861 [inline]
 get_page_from_freelist+0x2548/0x25d0 mm/page_alloc.c:3941
 __alloc_frozen_pages_noprof+0x192/0x380 mm/page_alloc.c:5221
 alloc_slab_page mm/slub.c:3278 [inline]
 allocate_slab+0x7c/0x660 mm/slub.c:3467
 new_slab mm/slub.c:3525 [inline]
 refill_objects+0x33b/0x3d0 mm/slub.c:7272
 refill_sheaf mm/slub.c:2816 [inline]
 __pcs_replace_empty_main+0x325/0x730 mm/slub.c:4652
 alloc_from_pcs mm/slub.c:4750 [inline]
 slab_alloc_node mm/slub.c:4884 [inline]
 __kmalloc_cache_noprof+0x3b4/0x680 mm/slub.c:5415
 kmalloc_noprof include/linux/slab.h:950 [inline]
 alloc_work_entries+0xad/0x360 drivers/infiniband/core/iwcm.c:174
 cm_conn_req_handler drivers/infiniband/core/iwcm.c:819 [inline]
 process_event drivers/infiniband/core/iwcm.c:984 [inline]
 cm_work_handler+0xb29/0xeb0 drivers/infiniband/core/iwcm.c:1028
 process_one_work kernel/workqueue.c:3314 [inline]
 process_scheduled_works+0xa93/0x14e0 kernel/workqueue.c:3397
 worker_thread+0x932/0xe20 kernel/workqueue.c:3478
 kthread+0x38d/0x480 kernel/kthread.c:436
 ret_from_fork+0x519/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
page last free pid 4404 tgid 4404 stack trace:
 reset_page_owner include/linux/page_owner.h:25 [inline]
 __free_pages_prepare mm/page_alloc.c:1397 [inline]
 __free_frozen_pages+0xbcf/0xcc0 mm/page_alloc.c:2938
 __slab_free+0x279/0x2c0 mm/slub.c:5613
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x14d/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:350
 kasan_slab_alloc include/linux/kasan.h:253 [inline]
 slab_post_alloc_hook mm/slub.c:4570 [inline]
 slab_alloc_node mm/slub.c:4899 [inline]
 kmem_cache_alloc_noprof+0x2cd/0x650 mm/slub.c:4906
 alloc_filename fs/namei.c:142 [inline]
 do_getname+0x33/0x250 fs/namei.c:182
 getname include/linux/fs.h:2526 [inline]
 class_filename_constructor include/linux/fs.h:2553 [inline]
 do_sys_openat2+0xcf/0x200 fs/open.c:1363
 do_sys_open fs/open.c:1370 [inline]
 __do_sys_openat fs/open.c:1386 [inline]
 __se_sys_openat fs/open.c:1381 [inline]
 __x64_sys_openat+0x13d/0x170 fs/open.c:1381
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x15f/0x560 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff888061a44f00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888061a44f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888061a45000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff888061a45080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888061a45100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================

This path does not call ucma_destroy_id() at all:
    
1. A listening ctx (listen_ctx) on fd0 receives an incoming connection;
ucma_connect_event_handler() appends child_ctx to fd0->ctx_list and
queues the RDMA_CM_EVENT_CONNECT_REQUEST uevent on fd0->event_list.


2. While the CONNECT_REQUEST event is still unconsumed, userspace calls
RDMA_USER_CM_CMD_MIGRATE_ID to migrate listen_ctx onto the same fd
(cur_file == new_file == fd0). Since commit f5449e74802c ("RDMA/ucma:
Rework ucma_migrate_id() to avoid races with destroy") removed the
same-file early return, ucma_migrate_id() does list_del() followed by
list_add_tail(), moving listen_ctx *behind* child_ctx in fd0->ctx_list.

3. On close(fd0), ucma_close() walks fd0->ctx_list head-to-tail and calls
ucma_destroy_private_ctx() on child_ctx first (freeing it while
uevent->conn_req_ctx remains dangling in fd0->event_list), then on
listen_ctx, triggering the UAF in ucma_cleanup_ctx_events().

Since this path never invokes ucma_destroy_id(), blocking it alone will not
prevent this UAF completely. As Jason suggests, a reference fix may be more
robust.

--
Regards,
Peiyang He

