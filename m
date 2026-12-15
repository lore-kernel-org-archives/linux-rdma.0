Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325810;
	b=kFgPX4LJ0aN+Cq2kerce/enbAn0kdQsZuODm/jZhIcCPE8QsBDVXGKECX0w3CJKFSGAk
	 mF49p9o91ORvtq4qLphFGGY5d6ZSHP7gl4vsHnlAUaXjcN7cVhEgwh1p02nifAAEiccJW
	 W6KJkKQo27wPvzusGrEy7R6nxmGtjtqj+vIpC33wPxXyyMKHYJdHggp0bePJA+W38Iqs8
	 nfW81GCJOz+8M4Be1TdrDvoKsXoSp+0KP0Fcg09CiMl/bQfiMr2n5/sakIVIV97t9xNVA
	 UyPSc/rWvinWApYaNOpNbWzmDiwcM2wT4U60hjl6/UHi73z2yxbdTz89PPA8P4jGZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ed3ywZuSdoVuhEUFnvwqYsBWyxCuokBx64xdpk8iu4A=;
	b=jC5HS5RbokqWq1qw6wolSu78NyW+4tAyOMmmkQqIf5+/64BCHMNYqm/47V0nKcPUqpBj
	 MN2giHOrV9AO2id3vmIOCBhiEmtLyclTZ90rQtvBeKIGXRncpkjRMt3/XPiWDgvZIIRNH
	 OKFWZQXyf/PFAn2VU+Wr5i+CD1Gw5msnSbAQH3AVYuop20tdd5u6ZPw5t45/dRcwbb6BM
	 3JhZOa6Cmimcfu0OScXntqDUhAMpmRixK5X0sDb/I14eJZwmTawI6fzc/Mt+ff/Fc5ujI
	 d3eaYRWy/b5qGYVOuyzZfLLZV+CN5jiySOp3efJNKJyZHrMwLZ6CLNiOW4qiK1G0WGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmYHdj9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B82606A31D;
	Tue, 15 Dec 2026 09:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmYHdj9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E771F00936;
	Tue, 15 Dec 2026 09:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325809;
	bh=Ed3ywZuSdoVuhEUFnvwqYsBWyxCuokBx64xdpk8iu4A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NmYHdj9SOzrYjg2NbMxj/rKXjOSwWA/cF1CNhYuVtEBKKM7bVOns83LoOAYn63qCs
	 aQvdtcFPyqjOtdhFMZH1vIhOfGoT8B5Ux4CG51p/woLIU0DWtxFtYhgh5WV+7HF3R2
	 UGn5VJoiFfLPR/GdMg2NteqxihUw/i3y9o8lq6zXvkOJvq6pCW2IRi31UvxFStO1fG
	 dBb5UZ+4Wooy6yerwG+TOOuluwdGpS6U7vh11kl0yCT22fRBAMpMoThMcoWruTpW5z
	 3b9VbKtZUPT3l8oZnNv8OwF/DRuBLUdh8MlLGVsFuBfaEclkNn/US5j54xgQg4MOGS
	 iMzoSd3gDmNzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BB3391B045;
	Tue, 15 Dec 2026 09:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179732580814.3974502.10043483681380417877.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 09:10:08 +0000
References: <20261210192746.3190572-1-bjorn@kernel.org>
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, dtatulea@nvidia.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sdf@fomichev.me,
 linux-rdma@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 20:27:40 +0100 you wrote:
> An XDP program that frees frags of a multi-buffer packet, with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
> packet or passes it without frags, makes mlx5 drain one page reference
> too many. This is a sibling of the bug that Dragos fixed for transmit,
> redirect and pass with frags left, in
> 
>   commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting for striding RQ")
>   commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/mlx5e: RX, Count frags freed by XDP on every path for striding RQ
    https://git.kernel.org/netdev/net-next/c/4f7b3d64ca10
  - [net,2/2] net/mlx5e: RX, Count frags freed by XDP on every path for legacy RQ
    https://git.kernel.org/netdev/net-next/c/93f42aab9212

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


