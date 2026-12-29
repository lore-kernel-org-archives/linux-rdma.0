Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585208;
	b=zrwgAVq1sOkvKHGgzrqN8/z8YHC/rouw4cYG+Do0Qq4gW6UbpZSGurs8YMZO4Oy3bSu8
	 6Q5UByqluy/hCt15YLiAunn45au4ZNY18qe5Ge6tRnEhJ9z+O5QE+lRdOuA+/i7YDXnCY
	 SCwBFd5e/OFAYp2GABT2dRJYF91dYpUXm58SRWyCPHJ/HwvZUhQbETEjMk1eytg2CXGcg
	 NpXUv+nBrMKAZVsVNp81VRjufkeJlHAHQ5P6oXNKpKpS3pJIT9wqzrY79O8QMeTbWzFAn
	 aQe4rySfU3heBzvQW7yNYWZIlRxi8iIfzG3auIAyOz9Z9GPaYiIVOMtsn24mE+Y52MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ziLPATSx5ajZWnDm3Zc5LrPxf0N5e/OKAB5wDSan4t4=;
	b=PC5EAC+KhQqtxuf5Rmrbi8A279iBFn9bFjyA6tGzH4KZ9SvP5cCyY6Ce+3qkHGnb1ujN
	 uJ/A6BqG4vbka5ItluicgZHmIns2ev0vOX/MiJJHicQ8PW1MyPgjqn3DUkbsUfMVcLRfr
	 QgTZf8ZqQ7UQrEc2FrsphUIkzMveQF5jaHpLEzEDYUH7v4emhGOjxewna35EYIgIGULTJ
	 QdpzabmSIin190l9a0quUjFkNndEZP7y9XWX63S0KMOrMz0SHa9gXArGrETxDvW5lV9cR
	 1zkoqYElNbHTqJ84mh/GRKjrvHa7OmxTNtsHdWaOyAvLncnhFoFh0sbwAJxtm7gV6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGVfYAe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35264606A695;
	Tue, 29 Dec 2026 23:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGVfYAe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0AA31F000D9;
	Tue, 29 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585207;
	bh=ziLPATSx5ajZWnDm3Zc5LrPxf0N5e/OKAB5wDSan4t4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CGVfYAe6LoscWov494iCwxYRoCzvjQXYh3Mld5o7iRY1eNZpwTD7QiBYbr3w2ks2v
	 0rn4FTvsnJHSwzCLS++zQxsSUq2negOfigmr+CcPefmpSPMu946Fmiu/dTchdqW0fa
	 8CnjMQV7UASj31rdaQS9CXHji+/iQDYNavXQT1Ftom9Fc5sR0/VBjFk3GqEL9Nc0jW
	 DbOsTu1iyAQr9DZANxNs2HHa0q5fYaTwbF2u9qurDCrtyRw4gJH3UCr1RhCdjRHF4A
	 VBq2xztbyaZ0w96JqBiLO0gExUf4BrI4+zzln8Qwud5iFBG776gzU2zDcNqXaOoZEE
	 32CMorpxUBtIQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6E78380820F;
	Tue, 29 Dec 2026 23:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] RDS: IB: fix missed wakeup in
 rds_ib_flush_mr_pool()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858520646.3100008.362142282997368404.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:00:06 +0000
References: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
In-Reply-To: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 08:29:04 -0000 you wrote:
> In rds_ib_flush_mr_pool(), a caller with a non-NULL ibmr_ret retries
> mutex_trylock(&pool->flush_lock) in a loop and sleeps on
> pool->flush_wait when another task holds the lock. However, after
> prepare_to_wait(&pool->flush_wait, &wait, TASK_UNINTERRUPTIBLE), the
> waiter only checks llist_empty(&pool->clean_list) before calling
> schedule(), and never re-checks pool->flush_lock.
> 
> [...]

Here is the summary with links:
  - [net,v2] RDS: IB: fix missed wakeup in rds_ib_flush_mr_pool()
    https://git.kernel.org/netdev/net/c/60622e426885

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


