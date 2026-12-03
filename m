Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314809;
	b=lMtSgrEv+OUrb2JprXB8+YJbzKjPTvDadH1eELIy8EEWjz2V0oHb976TzWc2vioiZwFP
	 UbvZhvovyvJKnmWxFsXy7jYRjau9G7VZNB0NL0qGENYo+wn+wUKGG9GSqBnXyUtW1bJij
	 eQaicZCT3hvIRTZyyEYMd7rIoF1mFonUxZ2P7UvNaA+cnsXppTe6yJaMC2CoiumMqOUDg
	 izoC5pkq7ZOg5cbDYVHLqCIllHF7wC/7nqvleBKi0rHIgjPLjtmgjqWn0PitlbInkvBiS
	 z0k3eycC7wAE5RashBFeeG/6h6IZlEqTKL6iSm9fXAG3qNjEk738zjOsEvMbiaJxMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mzspnisEMD25cXjdfqDU35UwjLd3AbKRQM00/pHZWco=;
	b=lyXCasMGf/fdoj8B+qbdN+IO1UD2nwkNXYgGQ19VKu/2PIzQ3ZLWM+4P/vGc9SuTBGYw
	 eN8BWzg4Ynob1UcVQDGAA9ylXGwJTMxFQTpKUTv+6081y/Gt1dIkSDJVnbUbLhKyG3xsZ
	 yHZVI+4mmwjgqN+P6xwDOLVCnaDHYfz7v6iYLOa5bxgoKJMkknA2zf11YlUVOm+Ae0YE/
	 /Q2EBrbO6xEBJMvRnD4XIykUUcnqFMTL8MCwJE+1Fhi4JZ0dYOpSOoBtkAlfg+ggzNbRX
	 RNS7NCPek7nPV0BmKv2KFkNsooUIzdwyA5H8PTxbXE6u+Cu+zUCFcCE32BklXr4tGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8aFsqJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F3B606A322;
	Thu,  3 Dec 2026 16:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8aFsqJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D661F00893;
	Thu,  3 Dec 2026 16:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314808;
	bh=mzspnisEMD25cXjdfqDU35UwjLd3AbKRQM00/pHZWco=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q8aFsqJk/MyFjfl2p0suCMXA0pFi2PLbx6u2ML0AL1hEFSTFutprVSH1WxUvNNpUA
	 3Pl8PtzP8jbMueRefNw53TarlpxL/PCxw3p6Bzs2m7H45RU/v8apCR914yN5SEKjsG
	 eUh0VnqxVgCktYDerv11lVO5JD80OyuD0ftJns0DSz70olAQN+5mInpxeUlaP0BKR/
	 w3LbzX4Fy4lHkW9+H78RrzvG+ggrCH6bvSypaj/N7FEOKp9IWXTPZe8owsT0ZWLsOa
	 BF3Q711rQaSDv6VQGUwZfsRNF+TDnm9YJ28luqfmF8PI+WWARkaf8rWjaztSB95jtp
	 FFTQS/lx7OQcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE76E3803326;
	Thu,  3 Dec 2026 16:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next V2 0/5] net/mlx5: LAG over VFs/SFs (virtual LAG)
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179631480750.2727104.11934799012437802061.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 16:20:07 +0000
References: <20261120075959.2533702-1-tariqt@nvidia.com>
In-Reply-To: <20261120075959.2533702-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 agoldberger@nvidia.com, gal@nvidia.com, jgg@ziepe.ca, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 ohartoov@nvidia.com, saeedm@nvidia.com, shayd@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 20 Nov 2026 09:59:53 +0200 you wrote:
> This is V2 of the top patches submitted previously here [1].
> 
> This series by Shay enables a LAG over functions that do not represent a
> physical port - a "virtual LAG" (virt LAG) of VFs or SFs acting as
> nested e-switch managers. New FW lets a VF/SF front the physical uplinks
> through a multi-uplink e-switch; such a function reports num_lag_ports <
> 2 and drives port selection via the e-switch (port_select_eswitch)
> rather than the HW port-selection flow table. A virt LAG is therefore a
> software-managed, shared-FDB MPESW LAG: the driver builds the LAG demux
> and vport-LAG in software.
> 
> [...]

Here is the summary with links:
  - [net-next,V2,1/5] net/mlx5: E-switch, add match-metadata allocator for nested VF/SF eswitches
    https://git.kernel.org/netdev/net-next/c/f6410ccb3aaf
  - [net-next,V2,2/5] net/mlx5: E-switch, match master egress rule by vport metadata
    https://git.kernel.org/netdev/net-next/c/3f7dd8986f8a
  - [net-next,V2,3/5] net/mlx5: E-switch, drop master egress rule under a SW vport LAG
    https://git.kernel.org/netdev/net-next/c/0bb4a88d63e3
  - [net-next,V2,4/5] net/mlx5e: Register eswitch-manager VF/SF self-port with switch-id
    https://git.kernel.org/netdev/net-next/c/c2ae9055a648
  - [net-next,V2,5/5] net/mlx5: LAG, enable LAG over functions that do not represent a physical port
    https://git.kernel.org/netdev/net-next/c/e30ffbe5c83a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


