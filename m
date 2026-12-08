Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721606;
	b=gIW0W3bluOkIT6gTaglNSStU+R5ybk8kVtOxnMhbGCfVYBYp+blhaMEyce9CqbuFJkmY
	 BgLtNdAZocXkICP2jDmsuULyrH/5Wtf4iUuwM3b5NVUW+2R1pCOFBhCXJzkJQOvtuCPoa
	 vIyDXm/rbI6w1XCA1LCRJTNcNQEXnN3xSKOKSps4KXWJuPxJRuTW//2ebPjwFdrawm871
	 sOe4qUCggCmogCGPXQpDGf3o0hpM3my9a2p79Y/V5hhEii9FU6tO9wUIP5Nn/H6vnfwTr
	 zYL2tApmCCcPevfsMx1hebyL5jETt8GljXLC4wiHrFNzgjzwshYDJvxCN4uvdO3FpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=I6JtbfSIXAURCcSRHSEv16ZZ6ykOYUghIenov3XqqOI=;
	b=s3DtIyH3EJy8cjnS93np8xgRDwSAVyu6w5ZpKU+IZZ+IZAfBVvIMBvr42oU+bZKXi8LO
	 2euqff3Tr3U2ZS4SWwoGj/0xHbD8q3BEtAcrVu9E1dXmskaRC3MLaJjfNYGF3jPNESpHS
	 h9ycYkLCPAsdvMLYw7T4R8jmMCc7OZhnojF1oDxvNw0w3IAUmZw1jkRfssEskG7woZNGG
	 JE6t91AKiExSrUttPrzo/pCC++YnOWeur9eXkezFxP+bvqwypt2GicMjFq+FTZNeOurjs
	 UzmWSQvTuuYGgCA5m97+oxABZeCSNuVHBsJL9nNwCLnBfHeDXgN7/Pre7qVdoHnzGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mjW+mhu/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89370606A336;
	Tue,  8 Dec 2026 09:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjW+mhu/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E1A1F00A10;
	Tue,  8 Dec 2026 09:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721606;
	bh=I6JtbfSIXAURCcSRHSEv16ZZ6ykOYUghIenov3XqqOI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mjW+mhu/GczGBUtj99Hrb7wUC+T1WbtV7voHRPHcQZEJphSzqsGEdHcKfOecIN2xj
	 embp58Qq+M8OEito/Pvf6+dwhgIncOwx3XV7ZOKVduz4GNPiUXuBqaT48PDA8d97FB
	 1hTh22TaDFXQ2IgyK/yVOlxbz+biBNhLAKYPYil7OncHR4O+c/ReOmEeL4SICOcxtA
	 tznmX2Uuh2XJZkXzmWBC62uf5aSy7endzSe9ipqh9ZRh0IPgBnc4/+92VqOmsTDigo
	 rpVZXF41yOJms88rJlG8qM2upo1f7eSt6w6kf17Jd9BGwfjH5g/Zs9Wq+ISZF3f45m
	 Ec1jKQUpolIzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C1A3924A7E;
	Tue,  8 Dec 2026 09:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] net/smc: fix clcsock lifetime vs
 asynchronous
 paths
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179672160515.589489.17601198450237591755.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 09:20:05 +0000
References: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 08:58:12 +0100 you wrote:
> The internal TCP socket (clcsock) of an SMC socket is freed by
> asynchronous paths: link group termination reaches
> smc_close_active_abort() and peer close reaches
> smc_close_passive_work(), and both can run while the SMC socket is still
> referenced by an open file descriptor. A task that uses the fd at that
> moment, for example getsockopt() or a socket diag dump, then operates on
> a released socket.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net/smc: keep clcsock until socket release
    https://git.kernel.org/netdev/net-next/c/312fd9d274c3
  - [net-next,v3,2/3] net/smc: remove the clcsock release lock
    https://git.kernel.org/netdev/net-next/c/ad3ecb3567c8
  - [net-next,v3,3/3] net/smc: document the clcsock lifetime
    https://git.kernel.org/netdev/net-next/c/8a4a7bff1a0d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


