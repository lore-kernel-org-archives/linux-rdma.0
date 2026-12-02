Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235534;
	b=Juz4BX6R/E+LxWhy6ZH8tO45E/o9zqYt2GpZglUlhWC9Dj3MIJ+LT/t1564En7GJ7XmG
	 oVU8+U6i1O9mF8V+dhBUzrN5dmebjCfN9ZYy82xXNaL8ydIJOPeYOOg37AQmHpkXQRW5j
	 DTiNqNvFb6MEGd5eyp5h/dol8DGxWWYycHQzsPMmGwjHRNRIgp4T25Fg/MSnCEqIAflgK
	 8OYGHv0bk0srsF3zc5THLMrC/bxIBsxhWg278T4893DR3S8Sq90QFdRLlsRNMnw5ieRcZ
	 C84bnr4MQLo5SFHTqnxX9NIzzpUQ3CPlAwIw+qxVblQP1reABOTwyMHXslsnMi9N/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235534;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNTAt3zTCK/M8pJxTRqYduHQLKsnIPvFicoRW4ax0aw=;
	b=xgVwAw3DmWuphm1d7gVg8JcpengdD2qkNTXUjw1Ik3tjegaETU+cC/r9I1HQHu5Nf3Sz
	 KRd6BvRiGHwuGEdCHIDDja8ya26cyif41nhWagDiQafrSA2+v3nAcE+xwl/Sz6l8lDkFH
	 FNaF+Z+jZ0VmjtlhgZofjjEshn+6qsdVZVDjgxtErVYpwAhuGoL1B7kxCtDHzICUs5rJx
	 VrYS75a1m7pDOXmdJqAM3o0ptu8+TWOZuJtQsHJeGXWwq2QUeb/XNC84pPYyDhGmnR+bm
	 rxlaayj1whsitqQVa5KRXWMDHKULgQr7batLjDbJy1lgpStFgOxcMGRtqfJkv8VXz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W4Auu31i;
	arc=none smtp.remote-ip=95.215.58.92
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD4606A332
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 18:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAD4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W4Auu31i
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fAatQsOZWepvRQ0U5iK0mp6ZKAlytJ5M2eHHWqyxTJY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796235531; v=1; x=1796840331;
 b=W4Auu31i7gLLjI9q88VXIdG+nDY5pMLQ2hGomzrO9ybFw6yG/XF3db62W7eGud/ZQcq+1maL
 2a8IpSreMe7UtefY5bj5I61xc1FwA3m4KMd2yfmOPWfpVDoA1Ig+5fMlgZ80VPoThveG9Uw6kWb
 pDJYgVl5yE88OSIPeqptyf8c=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ccfe32fb052f87e;
	Wed, 02 Dec 2026 18:18:51 +0000
X-Mizu-Trace-ID: 7ccfe32fb052f87e
X-Migadu-Flow: FLOW_OUT
Message-ID: <63fd6336-4370-4f2b-bcec-1e18c6b5ce84@linux.dev>
Date: Wed, 2 Dec 2026 19:18:50 +0100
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
Subject: Re: [PATCH rdma-next] RDMA/siw: Fix overflow in inline SGE length
 check
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202165018.50109-1-bugs@stellman-greene.com>
From: Bernard Metzler <bernard.metzler@linux.dev>
In-Reply-To: <20261202165018.50109-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02.12.2026 17:50, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> siw_copy_inline_sgl() keeps a running total of the inline data length in
> the int 'bytes'. For each SGE it adds the u32 length to the total first
> and only then checks the total against SIW_MAX_INLINE. If the lengths
> add up to 2^32 or more, the total wraps around, and if the wrapped total
> is small enough, the check passes and memcpy() is called with the full
> SGE length to copy into the inline area of the send queue entry.
> 
> A kernel caller that posts an IB_SEND_INLINE work request with SGE
> lengths of 16 and 0xfffffff8 gets a total of 8. siw_post_send()
> returns 0, and KASAN reports:
> 
> [   45.087395] ==================================================================
> [   45.087402] BUG: KASAN: vmalloc-out-of-bounds in siw_copy_inline_sgl.isra.0+0xdc/0x1e0
> [   45.087432] Write of size 4294967288 at addr ffff800080069038 by task insmod/418
> 
> [   45.087439] CPU: 4 UID: 0 PID: 418 Comm: insmod Tainted: G           O        7.4.0-rc5 #1 PREEMPT(full)
> [   45.087442] Tainted: [O]=OOT_MODULE
> [   45.087443] Hardware name: linux,dummy-virt (DT)
> [   45.087445] Call trace:
> [   45.087449]  show_stack+0x18/0x24 (C)
> [   45.087458]  dump_stack_lvl+0x60/0x80
> [   45.087461]  print_report+0x17c/0x4d8
> [   45.087464]  kasan_report+0xbc/0x124
> [   45.087473]  kasan_check_range+0x100/0x1a8
> [   45.087475]  __asan_memcpy+0x54/0xa0
> [   45.087477]  siw_copy_inline_sgl.isra.0+0xdc/0x1e0
> [   45.087480]  siw_post_send+0x8cc/0x1900
> [   45.087483]  siw050_init+0x2a0/0x1000 [siw050_kclient]
> [   45.087487]  do_one_initcall+0xd0/0x320
> [   45.087490]  do_init_module+0x22c/0x6d0
> [   45.087495]  load_module+0x3ac4/0x4dec
> [   45.087496]  init_module_from_file+0x164/0x180
> [   45.087498]  __arm64_sys_finit_module+0x334/0x740
> [   45.087500]  invoke_syscall+0x74/0x2c0
> [   45.087505]  el0_svc_common.constprop.0+0xac/0x230
> [   45.087507]  do_el0_svc+0x40/0x58
> [   45.087509]  el0_svc+0x38/0xa0
> [   45.087522]  el0t_64_sync_handler+0xa0/0xe4
> [   45.087524]  el0t_64_sync+0x198/0x19c
> 
> [   45.087527] The buggy address belongs to a 1-page vmalloc region starting at 0xffff800080069000 allocated at vcalloc_noprof+0x20/0x40
> [   45.087539] The buggy address belongs to the physical page:
> [   45.087541] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1270e8
> [   45.087545] flags: 0xbfffe0000000000(node=0|zone=2|lastcpupid=0x1ffff)
> [   45.087549] raw: 0bfffe0000000000 0000000000000000 dead000000000122 0000000000000000
> [   45.087550] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> [   45.087551] page dumped because: kasan: bad access detected
> 
> [   45.087552] Memory state around the buggy address:
> [   45.087553]  ffff800080069280: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   45.087554]  ffff800080069300: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   45.087555] >ffff800080069380: 00 00 00 00 00 00 00 00 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087555]                                            ^
> [   45.087556]  ffff800080069400: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087559]  ffff800080069480: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087560] ==================================================================
> 
> Check each SGE length against the space left in the inline area
> before adding it, so the total can't wrap. Such a work request now
> fails with -EINVAL instead of being posted.
> 
> Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Leon, thanks for your feedback on my iwcm patch. Here's a writeup of
> everything I did, including full disclosure of everything I used AI for.
> 
> The bug is in siw_copy_inline_sgl(). It adds each SGE length to the
> running total first and only checks the total against SIW_MAX_INLINE
> after that, so if the lengths add up to 2^32 or more, the total wraps
> around. If the wrapped total ends up small enough, the check passes and
> memcpy() gets called to copy the whole SGE length into the inline area
> of the send queue entry. In my test that was almost 4 GB going into a
> one-page vmalloc buffer, which is the write KASAN flagged.
> 
> As far as I can tell, only kernel callers can hit this, since
> siw_post_send() rejects work requests on user-mapped send queues. I only
> tested it with my own module, and I haven't checked whether any in-tree
> caller does this.
> 
> I tested it on:
> - mainline 19cc08c1a6a6 (7.4.0-rc5)
> - arm64 QEMU/HVF with KASAN and CONFIG_RDMA_SIW=y
> - an out-of-tree test module that I loaded as root
> - an inline IB_WR_SEND from that module, with SGE lengths 16 and
>    0xfffffff8
> 
> Just to be 100% transparent about AI use, I found this with my
> open-source Quality Playbook skill
> (https://github.com/andrewstellman/quality-playbook) running Claude Opus
> 5.5, but then I reviewed everything and made sure it's a real bug so I'm
> not just bombarding maintainers with AI slop. OpenAI GPT-6 drafted the
> fix, which moves the check ahead of the addition so each SGE length is
> compared with the space that's left before it's added to the total. I
> read the KASAN report, but I also used Claude Opus 5.5 to help me find
> the relevant bits and explain what's going on, and to help me write this
> description.
> 
> To me this looks like a valid bug fix because of the red-green test. On
> the unpatched kernel the test module triggered the KASAN report above
> and siw_post_send() returned 0 (red). With the patch applied, the same
> test got -EINVAL with bad_wr set and KASAN didn't report anything
> (green). When I reverted only the fix, the KASAN report came back. A
> normal inline send of 16 + 8 bytes returned 0 with and without the fix.
> 
> A reproducer is available on request.
> 
>   drivers/infiniband/sw/siw/siw_verbs.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
> index 80ef4cb95fc3..496838231ac3 100644
> --- a/drivers/infiniband/sw/siw/siw_verbs.c
> +++ b/drivers/infiniband/sw/siw/siw_verbs.c
> @@ -667,11 +667,11 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
>   			core_sge++;
>   			continue;
>   		}

The bug is that 'bytes' is declared signed while 'core_sge->length'
is unsigned. Just make it unsigned as well.

In practice, a trusted kernel client will not choose absurdly large
values for inline. But well...

good finding!

Thank you!
Bernard.

> -		bytes += core_sge->length;
> -		if (bytes > SIW_MAX_INLINE) {
> +		if (core_sge->length > SIW_MAX_INLINE - bytes) {
>   			bytes = -EINVAL;
>   			break;
>   		}
> +		bytes += core_sge->length;
>   		memcpy(kbuf, ib_virt_dma_to_ptr(core_sge->addr),
>   		       core_sge->length);
>   

