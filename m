Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955766;
	b=bpmwXhuC7khc/NT4WGw/q+lFZMTBG4+cUuEyYVXX2xfta6CdXc2CfZPAjRlD1SE4Io4+
	 Ku0MSmuEpK3iy/dZGRDzzmweUezjq7xp1kNvRhjS+Y0X2itSZXm8gZ78OxM9kVCrGcGzM
	 maZiNQJ0LnglRtXVOKkywi/Te8p79jSKHzzAu1/NEob8B7atB74LB238MXbVPw7M9vp74
	 K3DNX8ywRACLzeKbopODxYpwWT7eYySfsTyr7dP8CLWygUHiMLfTTKtsVfdObb144faF1
	 3zCnFmxQxCFPAkQ7DydjkrestbmaQfI5GaX3ceMUtT3s8G3q2YICVqj5litD6KFLgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955766;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=OL4Iq119Jc/1l6KFwhM3T2P6H/ELSBFHrcug/h/tgGU=;
	b=HdzcpXyVt9YWQRLKt8SMKsKpozJn5BPdkuNgvIBEowL+4ZKGcsGXWq84O7aFpBa6Y7A8
	 VVWIws2TF4bVLDnle83maM6gt9luiDRECFO2E8HCYLPxNw0pVLNEjJKJcBr4pfsQbew0U
	 kG0AlGHkN2huvOZR7lbnNrBKpNbBQRLsVM1b1TuJkWA56F+EQXxDGOKBZf5Ou8b7Omw9m
	 eyOgwxd0z7UI86N0VyOxllkSSpHser/4QEQNgmSiPrd/tuA8X+vu4BXu3lmXQN/TNDyhk
	 1kT5j7TZmnRAyhpGoNT74O2Wzkfwakg87C743u2DcW7VpNdiQ3JvysOjJ1wi70FJUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4CQGhzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D7A606A323;
	Sun, 29 Nov 2026 12:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4CQGhzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCAB1F000C1;
	Sun, 29 Nov 2026 12:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955765;
	bh=OL4Iq119Jc/1l6KFwhM3T2P6H/ELSBFHrcug/h/tgGU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=J4CQGhzqGucUFLO2ymUA1XTsYHCNmlcH8XAIsRIRLOZs5ADnUj+9uVBy/1KJ+VPI9
	 I3RZlk29pRgWqZPp8KZu36QbprUAiu862CvAzihx/I0Owu3xQqncg5Y/V5VchWrRof
	 dTXPiKMQpX4E3SMGyNKRxpbm+mjACaDhofF632ngUFLDyq5fyr2Vi+Rtew9xA6zfpw
	 xLXlIgb+DjatjEg9efQQJ4DQtIbHATGv9iu3qGGX1r/ucZowYnmnQ1aCbjeOrHwkXM
	 4lmvUVyvULmuzH1rLBVV9n+mHLH0WoHqZdQq5l9JFiFXxX51In4KPctU04gKgeCLXK
	 f87Yt6MwY9NPg==
From: Leon Romanovsky <leon@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, 
 Andrew Stellman <bugs@stellman-greene.com>
Cc: Zhu Yanjun <yanjun.zhu@linux.dev>, Jason Gunthorpe <jgg@ziepe.ca>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128191732.30232-1-bugs@stellman-greene.com>
References: <20261128191732.30232-1-bugs@stellman-greene.com>
Subject: Re: [PATCH rdma-next] RDMA/rxe: Release responder MR on receive CQ
 overflow
Message-Id: <179595576258.1478132.2686542613834297770.b4-ty@kernel.org>
Date: Sun, 29 Nov 2026 14:36:02 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15-dev-3ae27


On Sat, 28 Nov 2026 14:17:32 -0500, Andrew Stellman wrote:
> When rxe_cq_post() fails in do_complete() because the receive CQ is
> full, rxe_receiver() goes from RESPST_ERR_CQ_OVERFLOW straight to
> RESPST_ERROR and skips cleanup(). For an RDMA WRITE with immediate
> data, qp->resp.mr keeps its reference, so deregistering the MR while
> the QP still exists waits for the pool timeout and then warns:
> 
>   rxe0: cq#4 rxe_cq_post: queue full
>   ------------[ cut here ]------------
>   WARNING: drivers/infiniband/sw/rxe/rxe_pool.c:212 at __rxe_cleanup+0x230/0x2bc, CPU#4: cq_overflow_rep/371
>   Modules linked in:
>   CPU: 4 UID: 1000 PID: 371 Comm: cq_overflow_rep Not tainted 7.4.0-rc4-g7cd8495c0f16 #18 PREEMPT(full)
>   Hardware name: linux,dummy-virt (DT)
>   pstate: 61400005 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
>   pc : __rxe_cleanup+0x230/0x2bc
>   lr : __rxe_cleanup+0x22c/0x2bc
>   sp : ffff8000827f7680
>   x29: ffff8000827f7680 x28: 0000000000000000 x27: 0000000000000000
>   x26: ffff8000827f7a20 x25: 1ffff000104feeda x24: 0000000000000000
>   x23: ffff0000c1898c10 x22: 0000000000000001 x21: ffff0000e0b8cf48
>   x20: ffff0000c1898c28 x19: ffff0000c1898c00 x18: 0000000000000000
>   x17: 0000000000000000 x16: 0000000000000000 x15: ffffb8805418cf00
>   x14: ffff00029d6ba300 x13: 0000000000000006 x12: ffff600018313187
>   x11: 1fffe00018313186 x10: ffff600018313186 x9 : dfff800000000000
>   x8 : ffff0000c1898c30 x7 : 0000000000000001 x6 : ffff600018313186
>   x5 : ffff0000c1898c30 x4 : ffff600018313187 x3 : 1ffff000104feeb2
>   x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000000
>   Call trace:
>    __rxe_cleanup+0x230/0x2bc (P)
>    rxe_dereg_mr+0x6c/0x1d4
>    ib_dereg_mr_user+0xdc/0x220
>    uverbs_free_mr+0x38/0x60
>    destroy_hw_idr_uobject+0x6c/0xc8
>    uverbs_destroy_uobject+0xc4/0x5e0
>    uobj_destroy+0x64/0x110
>    ib_uverbs_cmd_verbs+0xa5c/0x31a0
>    ib_uverbs_ioctl+0x184/0x2a4
>    __arm64_sys_ioctl+0x128/0x1a8
>    invoke_syscall+0x74/0x2c0
>    el0_svc_common.constprop.0+0xac/0x230
>    do_el0_svc+0x40/0x58
>    el0_svc+0x38/0xa0
>    el0t_64_sync_handler+0xa0/0xe4
>    el0t_64_sync+0x198/0x19c
>   ---[ end trace 0000000000000000 ]---
>   rxe0: mr#4 rxe_dereg_mr:  cleanup failed, err = -110
> 
> [...]

Applied, thanks!

[1/1] RDMA/rxe: Release responder MR on receive CQ overflow
      https://git.kernel.org/rdma/rdma/c/a8671ee9bde181

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

