Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636014;
	b=Bcv+cazDZmopXDO5adJNzY7jMLLokfUym5HGIlKFVfyF1BaBORY5qzKGSviq3rAgjnLD
	 wQYCvkKehhdIs7x1oTwqyaMeI5cOggBySPmxy1lD7/H/HibJ6e1LTeTZX6CE+GDBNMAhf
	 j34KBJJEURo3NAW1vVSqNLLgB6nP4T3Je72NEePpugBobUWQGTj5nO++owJFYnM6HbYCo
	 6pHYNpTAZ/M+Rl7MIVAiS0JG9F1jcdOF0Rs+nMV5KBslM0UKEZrs0qMg5DLC+sv22Zi0Z
	 nvx9LYOWS23whjOZRC1yCwfsZBKlk2WCXqFOn24d0AWIGt6hQYk8AQ1FJCWEb5Ei7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wkRCTRQOHO8hDKqYtCCNvF3e6sINQCA/ieInpdRo/W4=;
	b=Y+wI87Zg4QAIqoB3AdZJ6k3AXumJyDmLvbHpitZ/rZP/qSIrNqjftBdlYgbBr0B5htPN
	 3RJzZ/H23yNZkpU7KfP3PqqCwmLXtTUx1oWEV1IlcP+BMH7IQGV/nlYZ1qlXEIT1caEx2
	 kVL6M0KlJJkpED8H8PJ0NKH2oAMFmDYht73knNYjQm01qSWLLPmiFi03pbjUDAr65+EHx
	 O1L54NWDdRYvH/QdC/9eRc0nCTJOeXUyZzXlX9huccyqTQFCWT4qF+a3OylA8Rem2m//W
	 8rD54MFapg141BBQvkCvxwCxIlXWpUq2BhqCB6HHwdzELCnviOUO3dRzKdqvEMnj8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvQUAkQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2843E606A6A1;
	Fri, 18 Dec 2026 23:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvQUAkQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DDF1F000DC;
	Fri, 18 Dec 2026 23:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636014;
	bh=wkRCTRQOHO8hDKqYtCCNvF3e6sINQCA/ieInpdRo/W4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EvQUAkQV4dT1TmoVdzOTrIDbmYUYxrn84Fj3JpPQmAGaT6Lg1UTwQ/naBcZV3oRcR
	 V7NlUcME+aMQ2bpnzW1eyakfxOtTNlHWwgiNqMAV5e8NPlRwxB8m/5y9BufzRU1Dk5
	 FLgl8wQVxOHJa2jU3HBCp3TYdmLYq4SjIkhZx3sAR1gqNS5z2pYNQJtmIyZ3vD58QG
	 +CyNC6ymiLstzDki6QGUHtwLYfreROHB5rB2GH8dEDEXNxncYQ4qYDwnW//ji+pjEA
	 PasE08cJTZ5NK4vwyAKFbUjPxl4pW9Wz1c0iRgy6atnQB/zKQZz6N+Zo69XQMfXxZI
	 Z/pbzHOEAb4wA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CC6392ED76;
	Fri, 18 Dec 2026 23:20:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/smc: kill the SMC-D receive tasklet when
 terminating a link group
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763601249.2024598.14267376934479586464.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:12 +0000
References: <20261214075303.39352-2-mjambigi@linux.ibm.com>
In-Reply-To: <20261214075303.39352-2-mjambigi@linux.ibm.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, horms@kernel.org,
 ubraun@linux.ibm.com, kgraul@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 13:23:04 +0530 you wrote:
> smc_conn_kill() waits for the SMC-D receive tasklet with
> tasklet_unlock_wait() when a link group is terminated immediately, for
> example when an ISM device is removed. That only waits for a running
> tasklet and leaves a scheduled one pending. The connection is then
> unregistered, which clears alert_token_local, so the later
> smc_conn_free() on socket release skips tasklet_kill(). If the pending
> tasklet runs after the socket has been released, it reads conn->killed
> from freed memory.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/smc: kill the SMC-D receive tasklet when terminating a link group
    https://git.kernel.org/netdev/net-next/c/5ddb3125d457

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


