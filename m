Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500008;
	b=lxZG9jNkWiljCqNynrjm9/rVbgaaTFvtvkmGIc2KY15Fmtj2ZOr8zqXgte2xR//xNp8Y
	 tA8mxmg4uGT6mXIF6f6WQq8p1uCFyEXjCRJXys9Jyw4+y+wta6gjDIbcjC0MLU6e6nFmg
	 eTl8Ma5VkPEZ3e5VmiEulD3JXaoqbpQEPEz7cHfqQnzhLBOHxLIqPNRZx9vZ1rWAV50hx
	 Hdt/LusPK+/PZN7pOyg8hw18ITdJLSsJO5b7jhKckeMXDkaLfaMYK4ta/E7GIjzujViW6
	 yR1bXR5d6kyyfshuT36kh7VgD8PKNEi/ocaxbMvf8eVMzbKI1jHgL7aUuBkMzxAfBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wh2qs8sAEVdV8TxSW1467ERe+KXAYpvChp9hPt4Y1XE=;
	b=BUZSxM7o55NIVxECUia4GL8JRoMv8rvoYOY9krI+BWRhNaLqco0BouN9SshZLCH8LqFP
	 /trg98zyYyKeNaGZrqYXx8f8wUfMX3zsHJEDr3OaOUHJrvO78g1mywsgSy/HK/u2UUDUi
	 7VdKVxX1OivRCfV+7hoy9Tx71mpL7ZKjevwJabdf5q3ZnXzPJt2W5gZixRtMFEpPLyMQ8
	 NmTOI4zetg/YN+9MbfJzDyBWrCSOmiMe3FXnry699/CZl97pAPiNPb8IipMgMXpf8AtNy
	 NIvaMwwJ07S/gXnARuAz3bWCzgxSZIjX2KTYgefnkRuY0eTPDzEBUKLo9vC6YHk38fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfzMH11J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324FB606A690;
	Mon, 28 Dec 2026 23:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfzMH11J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C4E91F000DE;
	Mon, 28 Dec 2026 23:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500008;
	bh=wh2qs8sAEVdV8TxSW1467ERe+KXAYpvChp9hPt4Y1XE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PfzMH11JK5D1w4L+6xaqp8Cn5Ai9ADYU22SQyzI71F37IqdQrwEWkZtyFftxdqJXY
	 hAf/2H5LLe2d2yfN9QeJDHdu2KSZgQZGRVXZqGgAkhUWTK/s/iWecDAOPVVhhqP2k2
	 fAL8HqCojwA4ZITckj4AWDBYO7qyq182hJmPuz0DQHH7BPdiQTy498NRR80R+tul3Y
	 xzuykl4CX+jfz5e4+2sd4RjPWhtYB4QaBuc4Gs0LaFs2NueamtVIlmakIW96Ry5P6x
	 Lda6z/74RqAvtwrNtNnLdUa1X123yGT9NClyHAbSox3UlHpT6tR2HW2xPJ8R4U4CyZ
	 eRiPxymIZv6sA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D23393106A;
	Mon, 28 Dec 2026 23:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net/smc: validate smc_diag_req length before
 reading diag_ext
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850000655.2058907.13346081101220833242.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:20:06 +0000
References: <20261221072034.55411-2-mjambigi@linux.ibm.com>
In-Reply-To: <20261221072034.55411-2-mjambigi@linux.ibm.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, horms@kernel.org,
 ubraun@linux.vnet.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org, hidayath@linux.ibm.com,
 pasic@linux.ibm.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:50:35 +0530 you wrote:
> __sock_diag_cmd() only validates nlmsg_len against sizeof(struct
> sock_diag_req), so smc_diag_handler_dump() starts a dump for a request
> that does not carry diag_ext. The dump path then reads req->diag_ext
> from uninitialised skb tailroom.
> 
> Take the request with nlmsg_payload() in smc_diag_dump(), which returns
> NULL when the message is too short, and pass the checked pointer down to
> __smc_diag_dump() instead of re-deriving it with nlmsg_data().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net/smc: validate smc_diag_req length before reading diag_ext
    https://git.kernel.org/netdev/net/c/d3e81d3d23ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


