Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696955;
	b=0ATtQBnGEWzJr8R0+DhMQsC3ve3FmaYnQDUfZaUWfG44vnDZO7zWzGMdoP8xPIyc5PLa
	 0RvVE7ueUEIqab88SXCNwcFoyKbO4JXzS+yRJYbwsXQ9UEMx/rCM3yVp7gisZbf3ZeU/9
	 WSdn+V4OPPWmug5Vr12KqHJdIaXosnLCLyGpeMvG0Nwqq2c97x2pN7Z+2yuVZU8C1HLNd
	 anI2M3MiAyi0fr+e5NsN8aBWwa/Ur6i8RYNr9ONXSFg9LAftVq05yZcQ3qJwI2Uw4/pr+
	 eZlHBgC4dfoXSMbhotBvvBTyhTf0oxJSNGbBip8spby29JKeNOAuRVymBmf1hxkn7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696955;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pAR3n9T8JmEh3AnDcG79HzsnTq1mel6csXLe6qRBhDg=;
	b=jvmn0jNP3Nek1Bddqg+JSV45BRdsiw+e4UQBCd4/SdKK1y8xW7Jvxv6qwQh9X9k+LYTb
	 ukR2dGXhBgapqSW2YIOEDk3nKGX1OWPRVZ8bONeDZcZEe8jN32JQbAB3FRFTnfbaXReW8
	 /+SL9TGeibNflw9KY6E0DkdnAIhEnAXyhJHYzymj9ue+kFZdIIAqymYMgT2JJ5BROiyVt
	 NCGZr7xcH2bi3WyY/szEwuaZK3bo9qN3mvmJmgzHlkBuhRn90p4AnoqAThGK0avklka1/
	 9DSlguuC2ufAXXsmMycU20qOsdf73J/TVGb6g7hMIbQd+KDhRMACgGvjY0lY+zjQrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=GHebaxeG;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EB9606A683;
	Thu, 31 Dec 2026 06:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EB9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=GHebaxeG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798696952; bh=sKcku9sh84ZTCV8pq8KhpaJ8aztBmTIWGiGdxa5ZkBo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GHebaxeGnxKIC5RszxhdkKRGu2+mg1F69G1IRFiCeEVjOxOoHi+0/8US4U6t94vRA
	 cJPGI+9mVO9H6BwB/8FmgpoOYoKFJkHJtdto7ixOzXoaB6yJfwlWLPlRhxjslgeqE4
	 1dchmG/LAwNqcVzr7VHgSfta96O+reyp7EnPX+/nQtheV7n037+EmEtj3utFOlt41X
	 ZDZnCnDOhAV3vljF+6bWdnWhgsIPEtER2QC0IBsh8fkOVTxK7YToYQQXZMbPWaqnus
	 mLfivYrPRoI8i43TclrrRAoZnbsS7fzQ6a7Ud6MO7wygjbvdXG1WoTJEl8LOnRDKRu
	 /GW6CAuWYDslg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 116FD44C0126;
	Thu, 31 Dec 2026 07:02:31 +0100 (CET)
Message-ID: <999c78de-8de2-49b5-a6b6-9ae9c8921cb7@corp.free.fr>
Date: Thu, 31 Dec 2026 07:02:30 +0100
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
Subject: Re: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261228143421.2496980-3-acassen@corp.free.fr>
 <179864141400.2435140.11931123321976749807@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179864141400.2435140.11931123321976749807@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/26 15:36, netdev-bot+sashiko@kernel.org wrote:
> Would kfree_rcu() for sa_entry and its work, or a synchronize_rcu() between
> delete and free in bonding, close this?


Patch 4 of Sasha's set [2] adds the wait in bonding.


> GSO packets that straddle the wrap are already segmented in software through
> xmit_xfrm_check_overflow(). Could seq_hi simply be xo->seq.hi here?


Yes by the code... The stale header pointers in
mlx5e_ipsec_remove_trailer() look real too. Both are older than this set
and need their own fix.


> Could the driver drop and count the packet when the current offload device of
> the SA (xso.real_dev for bonding, otherwise xso.dev) is not this netdev?
> Otherwise, should this patch be ordered after or together with [2]?


v4 will drop this patch. The XFRM fix [1] drops the packet in
validate_xmit_xfrm(), before it reaches a driver. This covers the
failover, the VF representor, cxgb4 and cn10k too.


> Testing MLX5E_SQ_STATE_IPSEC in mlx5e_accel_tx_eseg() would remove the
> mismatch, but should the packet be dropped instead, since this device cannot
> encrypt it?

Yes. v4 will drop it when the queue has no IPsec support.


[1] 
https://lore.kernel.org/netdev/20261229181011.3611142-1-acassen@corp.free.fr/
[2] 
https://lore.kernel.org/netdev/20261225031758.2043429-4-sashal@kernel.org/


