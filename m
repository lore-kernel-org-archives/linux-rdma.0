Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686209;
	b=0dwxyQZSv1ic340DtoWj+byjy2gPox/MCfMQKjPBBJ4k4cjLnS3iUMSLNjZ3X2apqTW0
	 z8rT36LP0E9oi58zdQMulXBbvLhgUHceNrWzspC3YEiRV7NJhrswHh3ti5v2+6Jemv82m
	 w2esGBNkPILn5myK0DrLYW/y1DdwRIxkWyRjjq+75emRW1FWnKehbEuPCvISe+aEalml5
	 uuQTESDJzfb1tL5RT+fIjD+HAszkCaJZ9k3JhWFjiLlQ/2swk6CqaKKFJ8dWzwLFKeYQ9
	 uMWv6SzPfiSsfQLVUrPc8VJFlvAFvcKfoJrsfOLfBmxa9fWm5keZgqw4J2UU8PnrYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=diwZKsYLI7QGMMXRtv+J5ECKeXMCu4PpMnw0Utm2whY=;
	b=FffScsOIbpYXlVcapP7Fre/jVPuQnl3v8EQFhIRkS4ldpNURASlb1hSNWeIcVXOZ47KD
	 PtSYNAMVyqM1cvwQe1Ie9JWbBdmaydQovs3GEZ3a1KdhJjq0ArrTuNZaJXLRBq09i4/yX
	 xjAnhXgvqku89dBExn5gaJkL8Its3xqOtzIrw8IyhTSgqjpehdEKOIPoZgF3jaGgpqhuS
	 G+YK1+pDWImXiMzclP8JCChQuTSzRRHXt+tJBzwhFGXM+CVbl48pyCHNzAxi14kO/xAB1
	 MAA3idm+dvE4lxhJ6ZpfSg2FaHEzlJ4xlaERkr/LmLFpTTTcXPtVFOexQG2jtS7koRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nL8nzvDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650AA606A330;
	Mon,  7 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nL8nzvDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261FF1F00936;
	Mon,  7 Dec 2026 23:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686209;
	bh=diwZKsYLI7QGMMXRtv+J5ECKeXMCu4PpMnw0Utm2whY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nL8nzvDRacIqIjq7jxvHysDdFjQ8VxHaofHTWJ7eSH0vbT4MO16mH0+cImSMEailQ
	 WRpjmZWnwlCgrB8KVTqiaMEnrxPAvnt/zMxdH+z9kvl6lj5sn0WdKXGBzKFqKyBWQ6
	 6SYAWoZxie3oYwhXT5pFyQtNiigUxNBWCIqRYcbrLgaobepQ8O6Mu5oGCl/Xwnrk2w
	 Jp0j6eXAoaYe6fQ1fA+5KDdPVYX0Z8nZkz/1wdxs+UmbTm5tfH0Iq9zHz4waQqqBLp
	 84IGUtPLd37WZafEqocX2VKhu+GNSFed7DjmJiBGNsVHsmCEZ5mFOGyHfkY305PFnl
	 bC/ewJQJvBnOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA3E3800455;
	Mon,  7 Dec 2026 23:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net v7 0/9] psp,
 tls: don't send offloaded contents in cleartext
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 23:30:07 +0000
References: <20261124010601.3995693-1-toddfreed@meta.com>
In-Reply-To: <20261124010601.3995693-1-toddfreed@meta.com>
To: Todd Bert Freed <toddfreed@meta.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
 bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dsahern@kernel.org, dtatulea@nvidia.com,
 edumazet@kernel.org, idosch@nvidia.com, kuba@kernel.org,
 john.fastabend@gmail.com, leon@kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, pabeni@redhat.com, raeds@nvidia.com,
 rrameshbabu@nvidia.com, sd@queasysnail.net, saeedm@nvidia.com,
 shuah@kernel.org, horms@kernel.org, tariqt@nvidia.com, weiwan@google.com,
 willemdebruijn.kernel@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 17:05:52 -0800 you wrote:
> While working on adding support for socket-less PSP associations, I
> noticed the case of IPv6 extension headers was not being handled
> properly for PSP packets. It will be relevant with that series, because
> it adds UDP support, for which the inner packet needs to be inspected
> to set the PSP nexthdr.
> 
> That led me to various other ways the encryption offload path could
> transmit packets unencrypted.
> 
> [...]

Here is the summary with links:
  - [net,v7,1/9] net/mlx5e: ring the tx doorbell when an accel offload drops a packet
    https://git.kernel.org/netdev/net/c/bfc41dd2f61c
  - [net,v7,2/9] psp: don't encapsulate ipv6 packets with extension headers
    https://git.kernel.org/netdev/net/c/ad1ce01d218a
  - [net,v7,3/9] net: don't fragment decrypted skbs
    https://git.kernel.org/netdev/net/c/7a4b2f431908
  - [net,v7,4/9] ipv4: icmp: don't quote decrypted payload in icmp errors
    https://git.kernel.org/netdev/net/c/098c4ae912cd
  - [net,v7,5/9] ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
    https://git.kernel.org/netdev/net/c/b9fe7a5d3164
  - [net,v7,6/9] ipv6: don't send redirects for decrypted skbs
    https://git.kernel.org/netdev/net/c/2cca0ee2bc1f
  - [net,v7,7/9] selftests: drv-net: psp: test ipv6 tcp socket with extension headers
    https://git.kernel.org/netdev/net/c/4eafd2d7241b
  - [net,v7,8/9] selftests: drv-net: psp: test that ipv4 psp packets aren't fragmented
    https://git.kernel.org/netdev/net/c/63cf85c4aa0b
  - [net,v7,9/9] net/mlx5e: psp: tso: replace only the length in checksum seed
    https://git.kernel.org/netdev/net/c/2e45e2a99a7e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


