Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631816;
	b=ApbBz/xJ+cPjb3DkLCMKQebON137deLlAxB/jQLO0p2K2FuPoAaXSrfmVwUw5mmXy9iD
	 UD4HjKDPd4cRJhJ0WscIuh6qEXweqSxwpPNDIEgn0DqwT12nltanSJ3lxdBMcIaVc5uNH
	 739QLpx7cCchzZXMTGX5j8nK0t3ADVP7Ns+1NnRqCcWFVg3sEtQyBmCZZlvNSiZhxG2dk
	 ReqhLiLQhxt3ZZXIOV0J+0zB8fNLm+O3wC8nHg5CpeAsAltIJftp6lyEW/LDmFGubBHfU
	 i6ZbaR4kz0/kk7dPOe4IZI3riL0cxZcCUZUJ9ABcrk0S3ucSATWvr7mp3HVNa7khXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/zL9jXPvB8r4GFvMGFqMeGNoDxBsoWIlDl4IsG6nH60=;
	b=E6b2piktQIiB4A9tXYy8tCtlbg6RLKUsnTeoz5TI2JQLpHdWFWxJCzuexGvTLsXXfzgt
	 TgUSmIMg7/c4XmIdqKLW3VInl68SZl2YAUzFAsr3QGkmY6A9khMvUJWeCGZFbQo7hMyTK
	 JU8BDl+fZA3H4yHGXmYdHv+55TpF55BsEtAKglWOeoEle8eNqpm+YtCi72v2v8dQ/GmK2
	 IKmoL8LSQVHrDgmoF57xiKJWGNsob3AvLN4bj9JqXw6NwpdVoQI3k3/VF2xFW3U02MjPe
	 C2nDBLkh4AIWwcE/k6No0LuBeu0U+7moMpXGLLraXCebxFQffMJ54o2uBsWCqas1qdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNOPkYEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326CC606A68C;
	Fri, 18 Dec 2026 22:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNOPkYEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C601F000E8;
	Fri, 18 Dec 2026 22:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631815;
	bh=/zL9jXPvB8r4GFvMGFqMeGNoDxBsoWIlDl4IsG6nH60=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fNOPkYEw2+0Znmx8yZVvqjqU72Z5D3tSIwjY0x/iZDc9y6pipxMd2+J/Hq/M0JSni
	 bmw25DRH9xNuh7PGEoeWBkFWX6sLfERRJdLPQJ0rhe4yQfidGwsNHj8sENRSFBYa4n
	 9dcdu7YggRPmNvUWFgevRxpmJ5kVUfDc0wH66yHeldLZE7xigvpiJM/HRv+IQYoWDM
	 D7igR25XSC4oL5auwmRRp9G0Cq7GSxLSG2W1KgDOwFYFqXF14ec1vbMq+ruiBlUyXG
	 JKDrYsAQDISsR4PfxgBvqmjflsq2NSqZEH2WndkSEOnFw2MOtWZf09w2WQJj0Qb94X
	 li9Y365zyAFeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBA3392ED5A;
	Fri, 18 Dec 2026 22:10:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net/smc: reject CLC ACCEPT with version greater than
 SMC_V2
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763181424.1981821.12151794621874567773.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:10:14 +0000
References: <20261212181528.2778191-1-arsenova@a7snv.com>
In-Reply-To: <20261212181528.2778191-1-arsenova@a7snv.com>
To: Yun Wang <arsenova@a7snv.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 furina.see.fun@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 18:15:38 +0000 you wrote:
> A malicious or misbehaving peer can send a CLC ACCEPT with
> hdr.version > SMC_V2 (3..15) and typev1 == SMC_TYPE_D. Because
> smc_clc_wait_msg() only rejects version < SMC_V1 and
> smc_connect_check_aclc() checks aclc->hdr.version >= SMC_V2, the
> message is accepted and passed to smc_connect_ism() with
> ini->smcd_version clamped to SMC_V2.
> 
> [...]

Here is the summary with links:
  - [net] net/smc: reject CLC ACCEPT with version greater than SMC_V2
    https://git.kernel.org/netdev/net/c/9287b6bb221d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


