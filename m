Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185217;
	b=eJ6PSSuXRiHkN9MHe+eFMGb2opj/5k1UasA+Z/UKdZUlIHx4V0wVgRYTmUQmsdlsLuLX
	 1wE67PI3XY258y3s58Vpws6yr0X116Q8fn6z9w9dhgretR5JlOwmCKHFPcjpwI0YtLATP
	 il/y3f2S7NSkjATeQKTzDyOCjdBkV6EarzgwkV0qoHJwG4p4MQyUJp035HmCkY9asdTIT
	 W341pEBKQ0hRnjkEJ4has6JeEzGa1RUe2UrjLiyv2lWaIAh/IuVBNgYOrPxtRPC+I8JSI
	 uU46Mu0wfCLagz92Aa34rQFv26NgGmrUjby8XaD+T8knq/rLlX/kjLEn8L9dWVxZ+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/k2DSwFjctrXSMuMYS45W0kxXEQp/Sr+jCpINtNEQO0=;
	b=LyL2SAK6juKfhH7UWItatSBHF7i+Oqi7OkMhbg9LKwMS21959YRjdrI21inZcevzJ3oR
	 /vfWztsKmz+FubG3+Xrp33KAbN1qkVZArGDq71kIqZnK8jG+j2Sy5AOg5rRyDvmUnG6Iw
	 fzbsTtmVJ9yiIYPwTvZlbOqa6sJibluvcCoXyIVV0Eg8XzylKVcztOoHRfKILt/Go/Iq7
	 hSYetnnkgIf+XnhTfXnLF3+kJL5Ss15uwfTbFh1wW1vdZ8RdyXqlQIWvQ5Nb/Iz/pzjMZ
	 6pAL5qnIy8ZW57q02CZN02linUFZUnKVTYQoT790ZbGBth5CHGz2P5VNvsbFyNBOfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjm5SJTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CFE606A6A0;
	Wed,  2 Dec 2026 04:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjm5SJTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FF7A1F000C1;
	Wed,  2 Dec 2026 04:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185217;
	bh=/k2DSwFjctrXSMuMYS45W0kxXEQp/Sr+jCpINtNEQO0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kjm5SJTD3Xba7GkEi1M98op7ZbgV4kUdo4dQk0kxymEv2niPs9Ygovvv9TVAQAsIG
	 Az8fihreGAdPhVk72iEsd6UffvnEyk17Lk8M54GkmkjRDLtRhuBV8axAmO3KK/tB+6
	 34EtxgJOzIfgmVVUy9FnACg4+iUBqGjrhrBkf+B3IKq+UHPwQHPy7htGu1irZW5vz1
	 idmqbOxdeJMxt3Z2/EEcY9JYBcW9XybvFTjgDHe4FXzLVwaNT8IdLtTfySNGCXrc2x
	 Rd6AWH3/HLp954OMpMWHTsTuJMSLWYIeK4c2x6HO6ulLdvZ/TL1jJhLMTN63WjzgTk
	 TTAHhI+qITkLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3466E380821E;
	Wed,  2 Dec 2026 04:20:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net/mlx5e: TC,
 use the owner eswitch for encap neigh updates
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618521574.1177297.8593843639381026527.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:15 +0000
References: <20261125210629.239095-1-tariqt@nvidia.com>
In-Reply-To: <20261125210629.239095-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, fmancera@suse.de, gal@nvidia.com, idosch@nvidia.com,
 jianbol@nvidia.com, kuniyu@google.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, maord@nvidia.com, mbloch@nvidia.com,
 razor@blackwall.org, roid@nvidia.com, saeedm@nvidia.com, shayd@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 23:06:29 +0200 you wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> Encap entries are kept in the encap table of the eswitch of the flows
> that use them, while the neigh hash entry is attached to the out_dev
> uplink. The neigh update and neigh-used paths took the eswitch from
> netdev_priv(e->out_dev), assuming out_dev is always the uplink of the
> owner eswitch.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: TC, use the owner eswitch for encap neigh updates
    https://git.kernel.org/netdev/net/c/3de4ad91efcd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


