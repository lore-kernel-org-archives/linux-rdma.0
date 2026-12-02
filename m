Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200270;
	b=DgYFOe2VISBDWhxAKz2/kvMqXznDwOS6SPfXNpjEiLgJQBgoxEZUC+0Nf1F/hxJ9RSLU
	 ct91zf3Q+pVF6hwI0/8j29poRbdp9agETnRy3cM5SrM29jQOD/Ninu+QfaeLHsaGcQ/eQ
	 /9TiftOy+jVrkFQO6Wp6c7S4PS8QsHy9s+vxxg2epOafLRV0KnZGhsOMNbayErksyQqUj
	 TOBdRTG0pSCdV5GaDM5QiuI0BJay/BXH8qUcZu8RY1AA9rw5wNV1+qs8HcvA0/Ltg/Jqo
	 KjN+4q9ribD+RheuR/LpFmtFGSvT1+n5IAlw+r9uXWytarhwEePyiv5yclZ7oi94KvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=577E88+13PUSRbcA4RPOHeGOKOxsSrNDpM6qxg+uIJ0=;
	b=vW9XwM70eJJOO7pqv+guEQVrEzOqs+/cbQwe2YCXxIQ2MqQ4gdq1bjnQxfK63hO1NgkQ
	 uupx0XvpLzb86pSRUmgK2NjQOb4hD7Qoue088xRUbnj4CSAeKrUCq439TUkLfUhsQUQjf
	 oc430ejJV3+M5gSmQjDk7yG6NzTN3lnvkFLQ2Lz9mfFdJI+kdGFCMvyN2igD6mLT0rxMo
	 oXH5lcfJX/NWK94lpDy5aikiqdDWl5HVNqSC3KSkoErhWYebnRHi2MHeCuInFkq6kyEw0
	 y8pUp21a5UVEvJBh400SqKEAD+3mZXU1cIrbhF9T4gXPCX3RDN5HzFd4RpGDdnWFTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPmOn7Vd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1AD606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 08:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPmOn7Vd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466491F00896;
	Wed,  2 Dec 2026 08:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200269;
	bh=577E88+13PUSRbcA4RPOHeGOKOxsSrNDpM6qxg+uIJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nPmOn7VdosDMRvdTC+YPwfxvi/Jur10BVxxsUmpU1Q+iGWxG352hTT9e7PLGZW5Tw
	 aMPsTlNSjPB32lm9iqwJUOSZvuD4gHX1HIZ/Ld0KVlvFViNW5SewFB+b5u5SgexoKN
	 yQm+xSCki5PifWR5au2ZMjhc7U2Y1AOBETknIU9fZhzkmvBrg0zlI5ZgTSUva6hCTK
	 VQFNNgUX3KwTpC9RLegasFwMqHFKL8RCZEfRbXfLJ0zZ2WDvmzJsQLYB26FWh865l5
	 7uKHkq8xbGgtzrzepIPD4FXTaTEM0UlZslDMn856qWVIcDdCA2RKoX1OeElKtuHPCi
	 0av8xEWwfmfEg==
Date: Wed, 2 Dec 2026 10:31:06 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>
Cc: jgg@ziepe.ca, linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com, kalesh-anakkur.purayil@broadcom.com
Subject: Re: [PATCH for-next v2 0/4] RDMA/bnxt_re: CQ and QP updates for app
 allocated queues
Message-ID: <20261202083106.GK31440@unreal>
References: <20261130145344.322857-1-selvin.xavier@broadcom.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130145344.322857-1-selvin.xavier@broadcom.com>

On Mon, Nov 30, 2026 at 06:53:40AM -0800, Selvin Xavier wrote:
> This series has two CQ updates (CQ overflow detection on P7, CQ
> coalescing for depth-1 CQs), a cleanup of the PSN size and QP HWQ setup
> paths, and support for requesting STATIC WQE mode per QP from user space.
> 
> Please review and apply
> 
> Thanks,
> Selvin Xavier
> 
> v1 -> v2:
>  - Patches 1-3: no changes.
>  - Patch 4: tighten validation of the STATIC WQE request (device SGE
>    limit, sq_slots alignment), keep the HW reserved WQEs on legacy
>    chips, and drop the power-of-two requirement on SQ/RQ depth.
> 
> Abhishek Mohapatra (4):
>   RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on FW
>     support
>   RDMA/bnxt_re: Set CQ coalescing max buffers to 1 for CQs with depth 1
>   RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths

I applied these 3 patches.

>   RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP

This needs to be resend.

Thanks
