Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621253;
	b=BDeb2ORpyGf4IES2XIw0X94XTf204+Lra0Zm7+3cMu9HLc78bzfugyCUSsoJLGTHZsIy
	 jvhh1C2Zly19qMG7825PXjE123riWiXAUruKd8MN8DECbOzKOXBDw2o9TOODgmWro2a3Y
	 DH2KP4nlfU3hgM76CiZu8wqoGYZc4zclrz7gnhnZrqdDh++ZoxijJg+RGEBFhcpf0EJqT
	 Ab2UJArmDc2u3IE2xogO3CCVqCJt9F66OsdKUV/CGBlHVc6aZ7Ksy2kyi7nCZSY4NYGMv
	 8L8y39s+Mr+0+T9IxIrydhmvH120pBt0cQXmf5wq3yoFnwwDGT0j+nLlF10/qtAs6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621253;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lFhWmOVRkQA7rEt+oe3MhVNeALIltRkBWQYfjFHPWmI=;
	b=MPjW/aTLH3QLQi6nnHcY5XDD3O6e1fuy1rc8v2BlNzkxgb/vVBJIfHVgwFdqZ7Cwm4Oo
	 KwJTEA+YSNpvPrBysEvxF8WxSrfcIwhMy2Rufr4iZddv70FGAIOcdWgboKHGIkJSYrUIl
	 ImrbPUCsB83JQ/rRMBthCtxfp+YRKQMVkSddHPYPfqdOkv8TjGyyhdCqhLsIbYhgsxDoL
	 kC/FhxDy3FgIeINIgzghYHJ0f2BKQasBcxxe8H8sQ9WT0BhdfnlS+QRm2suEhLE7cLdX3
	 ZKMwSn849g0dvHHlzAlKAV92FW6U8F9Y11sXlcnTsrq7QaxermRTmJN71nh6jc5VQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msg64hru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EC9606A31F;
	Wed, 30 Dec 2026 09:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msg64hru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119091F000DB;
	Wed, 30 Dec 2026 09:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621253;
	bh=lFhWmOVRkQA7rEt+oe3MhVNeALIltRkBWQYfjFHPWmI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Msg64hru4nm8e91k4FvdaUbuPWgpfVYLjGP+DXp9dRcFB9b3ne39W8V7mg2svXsg4
	 qzQEmtQvXnUz5X0P509EPgMhJHp8hEhH6W6+ZhNZBMMlygn+dDWPrVTT+InJAVl0L9
	 eEK5Jn8n2UlmAjmCPqH+2sX+31mZxIic5lockeeYsTwf7S6jDoXSbG3dfXeYP4b5tM
	 9TohB2ml2WxqJdriSxE8NrnXCewqH7ktgffFZwFj5cdyS/XviOULqFHr9zZhe8Gc1A
	 J7Lv3q6HeI3HS4g7bQWW8010VAmD5HUgqJcxAXbV3M7nWgisSicJ+QwppP1OFHYdsJ
	 S5vlXLKCBb0Iw==
Date: Wed, 30 Dec 2026 11:00:50 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, Daniel Jurgens <danielj@nvidia.com>,
	Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH rdma-rc] RDMA/core: Fix use after free in the PKey
 security recheck
Message-ID: <20261230090050.GI20225@unreal>
References: <20261227140058.3384878-1-sashal@kernel.org>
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
In-Reply-To: <20261227140058.3384878-1-sashal@kernel.org>

On Sun, Dec 27, 2026 at 09:00:58AM -0500, Sasha Levin wrote:
> Changing the port or PKey settings of a QP while its PKey permissions
> are rechecked can make the recheck read and write freed memory. The
> recheck runs when a PKey table, a subnet prefix or the LSM policy
> changes. The bug needs an LSM that denies one of the PKeys:
> 
>   BUG: KASAN: slab-use-after-free in ib_security_cache_change+0x4d7/0x950 [ib_core]
>   Read of size 8 at addr ff110001119a2030 by task kworker/6:0/52
>   Workqueue: infiniband ib_cache_event_task [ib_core]
>   Call Trace:
>    ib_security_cache_change+0x4d7/0x950 [ib_core]
>    ib_cache_update+0x76a/0xb00 [ib_core]
>    ib_cache_event_task+0xac/0x190 [ib_core]
>   Allocated by task 423:
>    ib_security_modify_qp+0x1e5/0xaa0 [ib_core]
>   Freed by task 423:
>    kfree+0x195/0x500
>    ib_security_modify_qp+0x629/0xaa0 [ib_core]

Please add full dmesg stack trace and resubmit.

Thanks
