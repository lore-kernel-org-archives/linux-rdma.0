Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577409;
	b=pbmTYqwYX03yMbuUEo7aL9y72g/Zm/ryW/OieBamwCss7GzzueXkFUA4SJ4jjNMYy1LY
	 EmmGt+xiIh5FMS+A396ick8OBSbGhxMZg1Lc2rAzHW8VTOu76QP2TL3POiQeTjcZXmpve
	 6mbIf5zSCyDQOaQCkeVlS7ATCFQeo6jK8Ev23pu4wvzjAgoPA4SKiE/R1rQaF+DqiZtIz
	 zQUTwKCMEB2yGQO8mFhxG6wCkFF/U1Xt4wMOtdnXRLs2c8LkXKDpRda/rXVK1BonYe6oi
	 XWl0ylR36aG8D4F3yU2V7f06zmTlZcS+G1euDTRTVfJ+BjC0mlfc4m9cj1Br39210kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iSre+4ahdNA5DP3ZooITJPNVeT2y3gtwu3O4vNVsUls=;
	b=AYWRd5K6M3tVxgLCKT3cD22m/BlfvywOXJjts6Yq2e+H0t5VsM2Yg+J8Gan2BJUSEvwG
	 +ughfb9IcTllKrucKtdwPDw080GJF1yFs/h+asfwhCFpqI3GMLjyrD3bZrbQZ5kDygu4G
	 SIR/bNMXDbIcjhGveUTEuo8Bj7EjQMth1n/eAvc1doDFS6qc3KRIKBWpD1lpm1bANwvCT
	 bp1cX4mnpeqxZbAlZ9hQ0Fw8rKbcbd5jY7jCE0zHhXKjWJzFe+Zq1HvTOekm3Sc7WVTJe
	 7aHdyj5gZhiLB5dvQQQ+vNMfLE6hp5FHYqeUCQUOEITrnU/bC9FW/867Ql1F0/Rh6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEjcy22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36109606A686;
	Tue, 29 Dec 2026 20:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEjcy22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77271F000DB;
	Tue, 29 Dec 2026 20:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577408;
	bh=iSre+4ahdNA5DP3ZooITJPNVeT2y3gtwu3O4vNVsUls=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RBEjcy22jnJIriyPn9ejuuUpgcou4yj2yXjwIGhiwwB0ClE+J2e497g3HNunpY4uU
	 QsY/icdh+sl2WxkLZidgmDcq2q15fQzK9phXGIwKUg2Fjzf9IcTD2WcKtLUI2VCXAJ
	 irKQLOTARY3V10zBiDbSsAf/2bpVXSml6Sm4dd0i3D8pEpw5dTrdpkzHh0nVZUBBPH
	 A4/K+M05KNwL48ibXsAz20hXbSDtmFpz65qlrZvm79Y4/tkWdE7QtqtLp1A03Ipktg
	 1vAzGcj4Y2c+ecggUEM2bX+jMseEL2rIhOLSGcX4A/GrJM4o17DNuriT58T46JSJNe
	 k/5c0N6EQCngQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D60380820F;
	Tue, 29 Dec 2026 20:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857740754.3055600.1532059384588519377.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 20:50:07 +0000
References: <20261218102241.3268842-1-julius@bairaktaris.de>
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, nhudson@akamai.com,
 mboone@akamai.com, ameryhung@gmail.com, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 11:22:38 +0100 you wrote:
> GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
> change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
> headers correctly") the flag describes the outermost header and
> SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
> removes a header would have to move the flags. None does, and a TCP
> stream that GRO merged and that crosses a tunnel boundary is segmented
> with the fixed-ID state of the wrong header.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/3] xfrm: make the head private before the output path writes to it
    https://git.kernel.org/netdev/net/c/edcc88a1805b
  - [net-next,v8,2/3] net: keep the TCP fixed-ID flags on the header they describe
    https://git.kernel.org/netdev/net/c/2ae9a9d8d17b
  - [net-next,v8,3/3] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
    https://git.kernel.org/netdev/net/c/ca21d9d56d6a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


