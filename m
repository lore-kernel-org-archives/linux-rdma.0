Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494720;
	b=JMJz3MkOvFqgyC9R7W5QWqHv+aUWwfFkp4ZIk28KM/rOheRxThTypvTFXQTzah6WND1c
	 bPGWvZvtZ+im3ZAiPzbSKVzM9sWNPlOPxm6EyTXFIExoApeWRFI7aXWhRx6VjrhI36OmL
	 0zUQQX/pwWj/eQ3LyJvmci/ILX9z5pOf9f1MXeKQZO38qR/0gdCZfQQXF72qm3hIfiYCp
	 HvpJNfCRwkFr1X/egyHbrNuVuioCAo69e95hRESZeGaRFWlBF3T9+DgyAX0ShEjx1D0fU
	 5eflrZ5zM9Y6dfyDdD/F/zPPv3OCgLnciIgC3LyoENpx9oBpTIJ+h7LAnfh12HSVW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SKQrHE5jcTU7v7o7nvjbVK4YOV2VsMLj8QsDBrGv/ms=;
	b=Efxevm1TI+cBaa4mrOwnll4wIn6t+SQXDFLSRzP5F2FBU50iTLcW/2Ys3JsTol8X2rCt
	 pfn9e6iR0NOaf5TTGKLpNCZl/C/uXyZtYt/aK/QRySFgiGH0UR0gz+wh8mZefSWMPMxIv
	 lIQTA5046DF1GeP0ZjCb153LMgldV0UQFdjeZNkY0ofQm54GX3xXRUmI4tedjpp0nEBsr
	 HoytKLiCw22EhkB8aibrK/wUKgqCn8pEp7UVYFykcJ1iCZpt/tGHSeKP90DEi19Lv/iYG
	 oVhS/NYTIjB/HY57VGM99s0ad1rNmq7L4+1PoyvR9Nvjq3ze32DXgQ90boGrzfIjivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NBSCdbgf;
	arc=none smtp.remote-ip=91.218.175.249
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C754606A322
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 18:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C754606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NBSCdbgf
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5aExNy1DrtTHJa+P2rYB+4iE0pQ3JujTDBDG03Um3hA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796494717; v=1; x=1797099517;
 b=NBSCdbgfLX6RBsODyuXIBFijJRB51kA8lHqS9TZzPbprou9/t++BMySUbrydlJQyfv+ojRFz
 ECD67rQG2b8PW+1bSPaP6ovoaATuSuMM5VjY0v7d8l4+IJl+bZbkyKry8hLF3dU506Pz8cDbz/4
 iZ1fa9Ckckwm13YVuH73PJFY=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8b4f77efc420cec;
	Sat, 05 Dec 2026 18:18:37 +0000
X-Mizu-Trace-ID: e8b4f77efc420cec
X-Migadu-Flow: FLOW_OUT
Message-ID: <7cca69a6-7e73-451c-b585-370c37f3de2e@linux.dev>
Date: Sat, 5 Dec 2026 19:18:31 +0100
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
Subject: Re: [PATCH rdma-next v2] RDMA/siw: Fix overflow in inline SGE length
 check
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205150402.97273-1-bugs@stellman-greene.com>
From: Bernard Metzler <bernard.metzler@linux.dev>
In-Reply-To: <20261205150402.97273-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05.12.2026 16:04, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> siw_copy_inline_sgl() adds each u32 SGE length to the int running total
> 'bytes' before checking the total against SIW_MAX_INLINE, so lengths that
> add up to 2^32 or more can wrap the total to a small value, and memcpy()
> then copies the full SGE length into the inline area of the send queue
> entry. With inline SGE lengths of 16 and 0xfffffff8 from a kernel
> caller, siw_post_send() returns 0 and KASAN reports:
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
> Make the running total a u64 so it can't wrap; such a work request now
> fails with -EINVAL instead of being posted.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
> OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.
> 
> Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
> Suggested-by: Bernard Metzler <bernard.metzler@linux.dev>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: Make 'bytes' a u64 instead of checking before the addition, as
> Bernard Metzler suggested.
> v1: https://lore.kernel.org/r/20261202165018.50109-1-bugs@stellman-greene.com
> 
> Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN
> and CONFIG_RDMA_SIW=y, using an out-of-tree module that posts an inline
> IB_WR_SEND: SGE lengths 16 and 0xfffffff8 got -EINVAL with bad_wr set
> and no KASAN report, and a 16 + 8 byte inline send returned 0.
> 
> A reproducer is available on request.
> 
>   drivers/infiniband/sw/siw/siw_verbs.c | 11 +++++------
>   1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
> index 80ef4cb95f..1a650f5f91 100644
> --- a/drivers/infiniband/sw/siw/siw_verbs.c
> +++ b/drivers/infiniband/sw/siw/siw_verbs.c
> @@ -657,7 +657,8 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
>   {
>   	struct ib_sge *core_sge = core_wr->sg_list;
>   	void *kbuf = &sqe->sge[1];
> -	int num_sge = core_wr->num_sge, bytes = 0;
> +	int num_sge = core_wr->num_sge;
> +	u64 bytes = 0;
>   
>   	sqe->sge[0].laddr = (uintptr_t)kbuf;
>   	sqe->sge[0].lkey = 0;
> @@ -668,17 +669,15 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
>   			continue;
>   		}
>   		bytes += core_sge->length;
> -		if (bytes > SIW_MAX_INLINE) {
> -			bytes = -EINVAL;
> -			break;
> -		}
> +		if (bytes > SIW_MAX_INLINE)
> +			return -EINVAL;
makes sense.


>   		memcpy(kbuf, ib_virt_dma_to_ptr(core_sge->addr),
>   		       core_sge->length);
>   
>   		kbuf += core_sge->length;
>   		core_sge++;
>   	}
> -	sqe->sge[0].length = max(bytes, 0);
> +	sqe->sge[0].length = bytes;
>   	sqe->num_sge = bytes > 0 ? 1 : 0;
>   
>   	return bytes;
better cast it to (int)bytes to show we know what we are doing :)
thanks!

