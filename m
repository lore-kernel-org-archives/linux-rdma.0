Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861414;
	b=4lfkWCGDluDy+N+mI0QgzQqV9DJ7SNtZC0x1ikEFlTTNS3XuaZUkgbHL54vphe0fskdr
	 Xw8XXC9Lvc53maCVgGyzgVX0yFbcHQs7e6eb7LHir/LQjk+mLIhgTQr+UKtOtarfvN/XM
	 yjEBpm2gJkLa8IybLXzI5uRmmb2wVmh110o/if7wOntdslTjovudJiYnUZNN1DgQU9/d/
	 pgXPUb/8EB3i1jLHUB06w5KnI5137/TCbrkfir6mJAhuqvFLwEQKyi0OGg0HsmcGIPCFt
	 TUKa1k9O9nCFmnSv9YHscHUUCh1Q1k4slqaXKDe5+xtyY/h4SSjPdjJAeRNk7YqMDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Tm4FMVGoieyutK1ZOY5M8+g5YiOF3IZw6Z+EFsro224=;
	b=SNPTG97NuHUV5SRRUHpcb+s1Sy5BlRTTIzQ7qgQXbNmJLDc3JPMJc2Gmu8DRc6yfl4Tc
	 a/uaW6Yg34OTKFFqSoF7cFjTsAgeZZfnKSorl5fi7/jDVhtoOpMHEOv2VamHu8KFRG6G2
	 RP7ZeDGBqwH4oxC0G5lJIUhLLqwdKlcNynjZvr8PUu+uXb0KYNeLw72r4OwwWUIfF6Yf4
	 3uLdo6tNnqqFOaM4jjc6fsMhdxTQB2sl4gtZ+BBHN6QFjjbjSdz0D8D3jxj7y04rAqqMZ
	 ghNHr7WC1n3W4Qd8nzAG/YKtAuYsLNkcs0pR81JwtilOVZRm0afTPr9hb0LPjK4R5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=io971ThB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FDA606A31A;
	Thu, 10 Dec 2026 00:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=io971ThB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E039E1F0092B;
	Thu, 10 Dec 2026 00:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861413;
	bh=Tm4FMVGoieyutK1ZOY5M8+g5YiOF3IZw6Z+EFsro224=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=io971ThBLzJ4oSDYCBbmFOUImT8Byz7wxziLuT78AOFasCLYrmCY0yCOffz0FQg4D
	 BJzTJRboxk0Ddxnr6bcvwoD5mV8doBqrwseOe9bX+1ZE+6CSHObaxQ8iga4wbH+iOu
	 V1KOTX0Y19bT6/CaeSUdeAgNe0VWokxYHrGNooqQ4pXORK/evBiKo8tBtTAGZx423f
	 H7FZjb3WP1Oi/dtvLN+xWPeMocXZOytViUb2h+5z8a1TDWrfxhf+aedM/2xU4gM6D5
	 ilUFfcQ73aV94rCVwNlrM9EHmkougl1B5NMFqvZXPNJHSqtztYXwk8qfJlywSfC/hT
	 1tIL+Cta7+MwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C8B380AA52;
	Thu, 10 Dec 2026 00:10:13 +0000 (UTC)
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
Subject: Re: [PATCH net v4] dibs: loopback: reset the client id when the owner
 unregisters a DMB
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686141240.2709786.17229127593845706544.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:10:12 +0000
References: <20261203-b4-disp-b330a4df-v4-1-bafca73822d0@proton.me>
In-Reply-To: <20261203-b4-disp-b330a4df-v4-1-bafca73822d0@proton.me>
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: wintera@linux.ibm.com, dust.li@linux.alibaba.com, pabeni@redhat.com,
 davem@davemloft.net, alibuda@linux.alibaba.com, sidraya@linux.ibm.com,
 edumazet@kernel.org, kuba@kernel.org, mjambigi@linux.ibm.com,
 linux-rdma@vger.kernel.org, tonylu@linux.alibaba.com, hidayath@linux.ibm.com,
 julianr@linux.ibm.com, linux-s390@vger.kernel.org, guwen@linux.alibaba.com,
 linux-kernel@vger.kernel.org, wenjia@linux.ibm.com, netdev@vger.kernel.org,
 horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 00:53:12 -0500 you wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> dibs_lo_unregister_dmb() resets the DMB's dmb_clientid_arr[] entry only
> on the last put. If an attacher still holds the DMB, as when an SMC link
> group is freed while a peer is still attached, the entry stays set after
> the attacher's dibs_lo_detach_dmb() frees the DMB.
> dibs_unregister_client() then warns at rmmod smc and returns -EBUSY,
> which smc_ism_exit() ignores: smc stays in clients[] and dibs->subs[],
> and a later dibs_dev_add() or dibs_dev_del() (rmmod dibs, ISM hotplug)
> calls into the unloaded module.
> 
> [...]

Here is the summary with links:
  - [net,v4] dibs: loopback: reset the client id when the owner unregisters a DMB
    https://git.kernel.org/netdev/net-next/c/88c283c15750

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


