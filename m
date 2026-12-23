Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985824;
	b=lfCzHEF0PGdm2tUm621coYjMOsjZx2b54A4ve3RwFIxmflTHeWePNxFZJI7xNDH00yt5
	 aHzBY8uVCNHw7gy7MdiIxvT1Zm68xAnz1vQaYPcI2bn7S2y7igFpBhaBBdU/rxDwvQY4w
	 BCFGYDhQ4gWQMBuP3RyM1yYIzwIGcoKQBnSPQmS9uW4yu8vFfzKI/WUS7GJVTxk3vPixc
	 Pa3LGLpvE9e4AaArxaA4TAXK1v+Y4bJ0OY1HB7XdNI1XBGPss1H22Iqpk7qq4vSiKUStf
	 ws94ZR9J8lc1nICki7bj/9juXwgFeQxF5DN8rV1WYs6fRa9V8D/A8pGudsnLydshx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985824;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NbxP2hgXKFQbrmzbvKYQKVF6AV557Owsoi98Y+JcPx0=;
	b=ZZkfimIe9MmA3GfNnrX4ydF+hvIUoaw7POwHZtWKv15zji35qLQeqK4ReF5J+2jJgQMr
	 c9crDuvvduw8Imwz34xpJ/baoLwtUsaPTT1J1UUZCytIZxqrcFDHAq9/Ung4BH1AzFAK6
	 srUj6ovFVWC6wWurR2RfWPg/2oYuOWJeTp+tV0Yc1xDxPw+eNuB402cv0n59vQ5zD5h9p
	 my1QVDjtxuZ0oEr/Wr3JJjlbavZ17gF7t+kvyBFYMQmaJpBpu4v8zY0AOxmFgnjtPqwxn
	 AhZDKtjLmbF8fyqFU+SqnBnm20I7xzEVakih2FkjqesbnQ5YdU/gtPJsVStSNQYCs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAhjGWf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B5E606A33B;
	Wed, 23 Dec 2026 00:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAhjGWf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F5E1F000D9;
	Wed, 23 Dec 2026 00:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985824;
	bh=NbxP2hgXKFQbrmzbvKYQKVF6AV557Owsoi98Y+JcPx0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DAhjGWf+wFbK7r6LkKx5ba9SvGDse8JcHMMKLqKUwGn/vSdyTrkBaWkeFX/BbRWm6
	 b55MVMdKmQL1eja5Bh+w6+QPQUf0u1klOdRdHORQUiSuerWgpVV/YYSONErLU4U9MU
	 eaBThloPQZ3ZSNivDvFR+3+4kZmFCGeoKWjFwbZMoA4dcd2reLCQyEVAiWu6XAasej
	 TFkxVWxMkIXUJnwlY1MH34rzklLwKQ3uApqft8Yffnyqxg4JPbNxaolzQNpvgSrONc
	 sSoYKMmxqkAm55exE4fta0g+aPwTNxtsRRkTeCx/On/+sOU4uOVbNyRkc1xJs7SpPM
	 ICJkl8H964Odg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DD83808236;
	Wed, 23 Dec 2026 00:30:23 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: save NIC TC table error before unlock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798582249.1371170.1617531346734834264.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:22 +0000
References: <20261220093510.183504-1-junlin_0118@163.com>
In-Reply-To: <20261220093510.183504-1-junlin_0118@163.com>
To: Junlin Li <junlin_0118@163.com>
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 17:35:10 +0800 you wrote:
> mlx5e_add_offloaded_nic_rule() creates the NIC TC root table while
> holding tc->t_lock. If creation fails, it drops the lock and then
> reads tc->t again to form the error return. mlx5e_setup_tc() sets
> unlocked_driver_cb, and tc_setup_cb_add() skips rtnl_lock() when
> lockeddevcnt is zero, so flower replace can run concurrently. A
> second add can replace the saved error pointer with a valid table,
> and the failed caller then returns that table pointer as a rule
> handle.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: save NIC TC table error before unlock
    https://git.kernel.org/netdev/net/c/05077ba4d842

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


