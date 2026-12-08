Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693407;
	b=sNJUsogzGEwVRbCZaAC/lLnfe3VhyCFIfhpAW/aozzg1oK+AONGAPpckhVG4OJ/2Ilcd
	 JnCOptL8zW/tBvZIDUSM+Aq5Ni+t3m85a6sy3o7riV9DajTvTwSHEwo6cZNDv/k0YIOEc
	 cNWOUY8f5DNapwrjFpQDb3w7sxfFfx80qO2j8Jt1iXyYjlyoGQthVhVztO646ArabWZyT
	 t2fe48CVAghc+vUr9gTOTHeSXCJKGtcGsNULA6soTRIL3cRVGiRgjGFYiKW4pUbWByD1i
	 BMwWlCKAbJDujC26g/vO+UeqC2sTLmtDaOcd2GnXfMaCJ3pG4KX2GSlHMdGReghs8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mGyQt3EKY83IjlVUkhvXSAg7H85bBh3aDsPCuJvk/hc=;
	b=k0IWAxEuWeqNNoY+HaRaNkG+YKAn4WyWrLmgWc8nF7OXk86cF7KumTFSlDCqMSkw2Eel
	 2S8s9NBeQ0np08H2xx8yocN4RGG8qrpynUviLs4z/0uBs+rFtlnSlG0Iz7Eat2bhB1Zb8
	 LHR5rQesKtHfc54HN2SlTIRQXJRLkFhFKjm8UT2dHSfEw8gweS6yf7GgeEhcnJaLats4Z
	 NYtRfAgQZiGlWcFxhmLHJ6tZENVnlbtZDRz11ejLmMZ6htKoRV6eBE1BntQA5nAiSUcOt
	 kMHM7FdA5EyBmExQ425al6Z6NkTPUrSal0RYfskH9uAHWBbBh30L2Zqsj1zfwCzUqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIavE8NR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D35606A336;
	Tue,  8 Dec 2026 01:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIavE8NR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3301F00936;
	Tue,  8 Dec 2026 01:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693406;
	bh=mGyQt3EKY83IjlVUkhvXSAg7H85bBh3aDsPCuJvk/hc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lIavE8NRZItWpsPhXb614O1TUkPzwJ4mVPlTCj3dkaInXIl57DadaxoAZmVIpH/sG
	 MC0QE66/EKUN9pgEfVXY/avFkHa5bW5h5QbsOUZIeulDBdZ5GqvHiiYKj/MkpiNs9v
	 IK66+i16h6R0EY0qvNxcM7ydLHuFomhTPPnfkjjz2XOcI1LYFcwwMxwiWtmgyNyK9+
	 SQD9KosJdAt7Onef8q9urJUlmYZx0G/SqUsyUrxQwGZX0o+X4IjAU0u1PSoub9Ax/J
	 dujsJ0Ob62ZBZU3Q6LsShUPgEYGknnyjtuYm/0xUgG5FAdx4hXvec+ygVUE7C0+ptA
	 rHWuPbKG3FSrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3FD93800466;
	Tue,  8 Dec 2026 01:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix channel stall on affinity change
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669340565.393359.2235257865075213636.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:05 +0000
References: <20261202110207.3387859-1-tariqt@nvidia.com>
In-Reply-To: <20261202110207.3387859-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, ayal@mellanox.com, dtatulea@nvidia.com, gal@nvidia.com,
 jiri@resnulli.us, corbet@lwn.net, josef@toxicpanda.com, leon@kernel.org,
 linux-doc@vger.kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com,
 rdunlap@infradead.org, saeedm@mellanox.com, saeedm@nvidia.com,
 skhan@linuxfoundation.org, horms@kernel.org, tariqt@mellanox.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 13:02:05 +0200 you wrote:
> Hi,
> 
> This series fixes a channel stall in mlx5e_napi_poll(), reported by
> Josef Bacik with threaded NAPI [1].
> 
> When the poll has more work but runs on a CPU outside the IRQ's
> affinity mask, it completes NAPI and re-arms the CQs, counting on the
> arm to raise an event that reschedules NAPI on the right CPU. The
> device raises no event when all the unconsumed CQEs were already
> reported, and the channel stalls.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
    https://git.kernel.org/netdev/net/c/8e1a31aac17e
  - [net,2/2] net/mlx5e: Fix channel stall after NAPI moves to another CPU
    https://git.kernel.org/netdev/net/c/ba743a69106a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


