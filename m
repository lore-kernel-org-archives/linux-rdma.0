Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126406;
	b=LPLhgzjVHb5lCkz7r4h1MkXjUo9nSGfM0668q+EU0D4K41CaKCu6W7J5JaMa6tV7BnKl
	 4Rr1n2toyI1D73m47Wz62kX6oOIYuYkw0zEn62eq2hYWQ53XJwVmlsjVEc0qt6muEs6Kc
	 U7O2nn33rEp88cMfw9KLpOlZCsCVrNCoDh8VMdBxfzooU+B8ywfqY/KlLFAc1VP2FoihD
	 Y0GNorLVfgrm7XuSlxRnAbFclvZcBUBje3jepF6PEbwKHdA6J4ngpnqk1gdQYi9zzgL0h
	 XQ/XH2QjWIiF8hKoQaKiv1MXh0B0BqUJ3xuI0HQFuCWuQzJd8BwnBhHH8yZe3gB7gpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dfYLUWVUSHTRuL4w47jUIkImlP8AvdUZvRB9usejKe4=;
	b=fbPLMT7u4BAX88CTRVj/6WydlQK0GgaOY5wNAgkmZdGYUU8aYO+LQgjx+djfECBPjwts
	 0zyVCJp550sKCtj5iDx4W//fadp0siGmKzwa17oVj6SDNoFWzR404XtK8W/vFOpIIEa7R
	 gNEBmphmVyUxK4NjHj3KZAm9gPH0GeeXm//DH7EfbECcE01C68md6VULsG1qvlC1jAbJr
	 VfebkAbPsQjefhR+S3anNtm5ZPeqHgGog2trknvl8NSH2tMKLSFlPmvJHJaJtEYAibzw2
	 s1Ztd19yKyY+Nt6xtXqf6u/Dhw8JuWoIM3sSPr3ruKgu9QRD9L9pRKhDp4G4GpkvEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYe4hoAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9DD606A32F;
	Tue,  1 Dec 2026 12:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYe4hoAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4BB1F00A20;
	Tue,  1 Dec 2026 12:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126406;
	bh=dfYLUWVUSHTRuL4w47jUIkImlP8AvdUZvRB9usejKe4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MYe4hoAZ7OehAhAD1gwD9S30fwsTvWDL/MQHkNfbh5dY9AtXmUKJOwjWBJJNJfnON
	 SDTQ3uIhHMxWdVlp002KRIgpLmjepJlgi99PqgCYZkt1rcgzTuT45VD6/9qXEfM4hs
	 VD7ACD2KCdI0T9XGC/KO1FHdFg56CINB4FfJvOyr/3RJxWZ1m+8FcDdQ3KqIhVWIAV
	 X3FqdNWUqjSFYehswBVf9JV9+EgtEryE8ycAzu03Tr+JjUxYK+kzQEyn0t54dCJ7Tr
	 NYf8DnTRg/iY4kF1Duzl3KFwI1Rz/tlF/758Cgz0neMesU7HAEBuUFFSEeFt+Zqx1p
	 3SpWmAbwfxgEw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBA7538068C0;
	Tue,  1 Dec 2026 12:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: HWS,
 fix action STE double free on rule update
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179612640450.224468.3763718243456860729.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 12:00:04 +0000
References: <20261123221310.4045513-1-acassen@corp.free.fr>
In-Reply-To: <20261123221310.4045513-1-acassen@corp.free.fr>
To: Alexandre Cassen <acassen@corp.free.fr>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, moshe@nvidia.com,
 kliteyn@nvidia.com, vdogaru@nvidia.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 23:13:08 +0100 you wrote:
> An HWS rule keeps the chunk of its action STEs in rule->action_ste. An
> update saves it in rule->old_action_ste and frees it once the new match
> STE is written. When the new actions need no action STEs, the rule still
> points to that chunk. Its next update or its deletion free it again.
> 
> Two rules can then end up with the same action STEs. A packet of one can
> get the header rewrite or the meter of the other. The second free can
> also dereference an action STE table that the cleanup work has freed.
> Neither was observed.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: HWS, fix action STE double free on rule update
    https://git.kernel.org/netdev/net/c/7903980261cb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


