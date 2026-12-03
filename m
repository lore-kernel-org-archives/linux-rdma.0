Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286163;
	b=TENZcaKTVzGTex2MPCQI1yM+uu4nSwBvybbVVwHuxZRxTPhq/s2/u82qBiOKyj0TqwBL
	 J2vlN/k6Iz9Mjj1pz0Fa1c0RhJuRGYFjoZ3jEZevZo3wXPCFxyrm0W/rEnf7esWEH/KS5
	 lDYgemKi82TPv1aMwNPdOL2V/JoRMnRTSGoKDsarjg9mE9GORy2bR3u8TTSnN4Rl72vvu
	 rGbIQQFw5f33Rjz6aUKNAS0HC5mZ34RKtJs5tPAimhDenZ+x8ds2KjLoe0LhXid8WvKd6
	 miI33rH8gMnmBhT+JGhvGfYvuYMJo/2HUw/nSt86SGWcrA/yZ7FAtlgx/0ACbObMuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286163;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=4RPp54P+ZP31kK6N1AUsOgT5zD4zKvbay+4vT5T032k=;
	b=nwELlqj4XkNQEBYYx3M4s8FmhuIsqiZjsXv5jyXx6vLmeXAuAz9QdTTdG88bbwUEc8Ar
	 Tg7dA9+Lhf32Bs7ErRTWVuCh7HUUP5dutRIyevVgCSyps+K7RjfZvzqV1XuEt95I7BOio
	 efE6dR1aqL2ziom5HR4/dUZ5ismRI/LznxEfvj3bRjeKuMeFy7VODuccaqI9Jwg7sPbf4
	 J6qL5lQYNTQqMuaBHVGSVuFzdW0nv81K+bT6GkUkjaz3h9zvm4zvuCNKFW2WY4Bd/dLxF
	 5ixBL0E34gLiGOPd9wePd1b+kmbLFiHfJB8T7yKidPeDdFlRfXRWxXfxXyEPiAWf5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WvNfA1y+;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22052606A322;
	Thu,  3 Dec 2026 08:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22052606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WvNfA1y+
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jg70P50KCz3xdX;
	Thu, 03 Dec 2026 09:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796286149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4RPp54P+ZP31kK6N1AUsOgT5zD4zKvbay+4vT5T032k=;
	b=WvNfA1y+kjpbPjN4dopgE3WJbRAPnbm/QrooYPW76h0UdOrYtXsmdorIVY5oOspiLoEbcG
	fGPAD300+mnrOrJ6yYDr9eBBtHMxkSZhWjZcV9pyxRehDH22Oy2L9nx8L7AfoTPtD1uXV4
	hEqgKqITBVCkWS9ioXW+GE53bQpDOLXVQ/px3wp9ayVhnpJEEdOYqj9qlyxoRcNNvSueRA
	vAafp/4+ofXmgMNbbp34elkOVNnyFgZSsa5WVn1u4NVi3EeZFelea3A7ZwEWkZdnKzPxtL
	nboKlara9Egq8RTkJGeBCxJY87PepdGBVLMwZw5JwL+SsExV5fv31Imt3eEvjg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <40595d6f-7c3b-4dde-a395-be1128040331@mandelbit.com>
Date: Thu, 3 Dec 2026 09:22:27 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
 cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axB8nZYhDtPe4Ixk@devvm20253.cco0.facebook.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <axB8nZYhDtPe4Ixk@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jg70P50KCz3xdX

On 02/12/2026 21:16, Joe Damato wrote:
> FWIW, I was looking at the same issue on a CX7 machine and started to cook up
> a patch very similar to yours, but ultimately got distracted and didn't think
> such a change would be palpable to the maintainers :P
> 
> I probably won't be able to test this for a few days, but I am very happy to
> this code making its way into the driver! Thanks for doing this.

Happy to help! I feel the impact of this patch is greater than what I 
imagined at first :-)

> 
> If I get a chance to test before this is applied, I'll reply with CX-7 data.

The more, the merrier. Thanks!

> 
> Reviewed-by: Joe Damato <joe@dama.to>


Regards,

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

