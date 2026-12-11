Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962814;
	b=gkp7noZGhV1HiM3f/oXlMFj38O7hFu7TXOYIdhjmio27FxCofAtXjcQK0Pw8PKPS4KVQ
	 TFw6kjRgoZ92P68/KqeKC7r5J04m8aWz8OiFKptetUbNFucLX5BeM+13OYIeEP2RrWuvz
	 asrGgaO+3uj+ZUgE669mcr0dclgbz6cdYvwDZqzQPrABVAAxervkYT3Xz9+7kulvI/w5A
	 yUdOzEyM42nJLAzRb1nirmixbDoprGP+BkqTIO4/Hs4TEv5HjC31syRP7/KumunNf6xmQ
	 Gjd97H6WM8WKTqN5hhtSs7PmEnpZhQO9I4cw/MyzjOuTp/agzE2ds/tIBt7Ch78N8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JvsSc7eEpMB6JK6La3F5E3TUtjAK2r5XruJl45WlY7I=;
	b=uZDhapvGTdBhqV6RVbZst5vWgoaNYztTlfodA2Gs7/K5mEUM/yCcDtpbdsQFfpmuaVyh
	 rbttXH45Mnw7IwnlOmC/oQ75R+AT3/FiNIMs5DVCTjWxOewPGTGG0DgxYBECsQTe90eGQ
	 EbzoLwFslTKGEUXTgkENTcic86wWpax5dUmq3wanONeeeCjek/7yoVCFs/exQt6jRnr5p
	 qgfWB4P48Lk7s4REFSvAhbJ9EZCfzATrCH6KA9ERBzlLJHNW8BQNmcBjIQ/vMgaCc3iZ/
	 ousyLF1X+yNqfk2/GihBHyNw5I1GfFRnEIgu4+VAY8gBXV9Mgu25zvAvO+mupliTG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZHHdbmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09072606A339;
	Fri, 11 Dec 2026 04:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZHHdbmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A7A1F00A04;
	Fri, 11 Dec 2026 04:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962813;
	bh=JvsSc7eEpMB6JK6La3F5E3TUtjAK2r5XruJl45WlY7I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jZHHdbmP8I7/xmDAmVLyYGsVmEGjeYGHqmskp9GocjdwHbg08TSDstyQaSGGDMBjn
	 BSeomFurwghqoH4CGYjjHFbR2HpbqRZ5fYM3QPrhcwksL+2liWf8wPGPy9W7IClIMZ
	 D/T7W154pZl0W0WMrsWy33x/9AaC84t88w6ln+LhEuWD90nHdizbXOkg0Trww1S4Cy
	 bWwDhBrjuh7wQC3uOHm0TcFaMBjIp3pbVStwhxVSQs2XRxbNENtMWowzLhH5I04qre
	 vbF2bWjpP7/8y+XKnRt512tdYhsLsNycjxtJv5JWsq9CHXprIM4yUSfzxDy8/KU2uO
	 IOAIn49maozew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AB73803221;
	Fri, 11 Dec 2026 04:20:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/smc: unmap the sg table when a DMA map
 coalesces
 entries
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281215.4064330.1238279880901370555.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:12 +0000
References: <20261204055639.228261-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261204055639.228261-1-mjambigi@linux.ibm.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 06:56:39 +0100 you wrote:
> When a device coalesces the entries of a virtually contiguous buffer,
> ib_dma_map_sg() maps fewer entries than requested. smcr_buf_map_link()
> fails the link with -EAGAIN but only frees the sg table, leaving the DMA
> mapping behind.
> 
> Unmap the partial mapping in smc_ib_buf_map_sg() and return 0 or an
> error, so the caller only has to free the table on failure.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/smc: unmap the sg table when a DMA map coalesces entries
    https://git.kernel.org/netdev/net-next/c/8d601cbf2a1c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


