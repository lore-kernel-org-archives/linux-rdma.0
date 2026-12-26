Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327817;
	b=mC1kB+758eA+qF+72n/bYHGzBRRqIJJXGzgl72jp+5HLFEaq/9+LVFD+PtPvtZY3Ulw/
	 gvIb3mcU4dY1SatsuVY5ppbpymZZD/cS54IlSYS3xOcK6V9Jhvq0fP8BjVCCPfveSa2fF
	 NUpmDnFpEseCm9IWdB3lsFGYaqrYizALI+Mv3flvX3jOZvZ0dWpzV1n0YXXrbdTiDzI/t
	 lbMzfGuijk0bpWbNCath2nkAXoP6eycsmGRpy2pv4mB8Rf7WQIFJTn4QpEm5P2F3BLSkK
	 GXJgMUNFEjneF9/3TVtnwgkkUa6ETCS8Ps9OclFNSLdhCbWX8D60m0AygRfSrEnKwWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z7OsaPfc5VWOu+RcD+He6ASDffvwq9+0orZkm5SF5xo=;
	b=pVR2Fnz1XpqCaC0YvuxN+mWhTXMtnsdWsndYCXh8G6rqXugW/w7vrs+rkGNToZC57M+x
	 Z+u1nWw4oFpZ08BP9NffbhoDC8kzSQVA0Fpbbvq1btofDfSgMvrE41S1kF/H/Tp1EJ4Mb
	 6Qi1kZYK8KWzyeQ/YIMduIyEowrO/pd9wyFX9DqPUlGej/OGuEQXhbWXtbDCoc8drma+O
	 /LLnHvSXrjCGYF4uSzPKETQLM/Ir54M0dajRcZo5Z3B36gofqcbwVwu4Uk9kes79g0n1S
	 VzHL775E77zybb9ptH3A3Rm2rXbnVzT4qK+Qvs7cC9w8KZJ3CBNDyArhInVZVJ+yYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkreLEtK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32028606A33F;
	Sat, 26 Dec 2026 23:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkreLEtK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6411F000D9;
	Sat, 26 Dec 2026 23:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327817;
	bh=Z7OsaPfc5VWOu+RcD+He6ASDffvwq9+0orZkm5SF5xo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DkreLEtKEl3w0mYwjX9p1TUcSyOpBlNgQQDfFtVlosgqYx5uAQ483PgevXBXT4UL0
	 JDXNx0K1OuF2PQ8UnhsnVx1VdTRdHdRcyCVwL8RS3qmqQR99OFjXV0mDirlwODdzNE
	 lUwSY0gO50LgZGgkZGxd77XhHyENN+ERKffnKmq/Rp0MRrUoOSGz5b1H0/hZuIjJFO
	 j98rxFKaSQerXv0dxKl9QJsaveEt2EKFE8aCkROjoFOuVnSeLqGZ/x/LrF4ceHLt3S
	 E6eBSV7/3sZbGJXNLzE7C19AZWc/ivcMRbEhU+2DzYYDzBUjafKZJUYcMMRk9+wGR7
	 pc5k9QK95LSKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D3E392653D;
	Sat, 26 Dec 2026 23:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/smc: keep the read of the urgent byte inside
 the RMB
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832781553.1075103.2427547623310316757.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:15 +0000
References: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
In-Reply-To: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: davem@davemloft.net, sidraya@linux.ibm.com, mjambigi@linux.ibm.com,
 willemb@google.com, kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 dust.li@linux.alibaba.com, alibuda@linux.alibaba.com, hidayath@linux.ibm.com,
 tonylu@linux.alibaba.com, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
 guangguan.wang@linux.alibaba.com, linux-s390@vger.kernel.org,
 wenjia@linux.ibm.com, ubraun@linux.ibm.com, horms@kernel.org,
 guwen@linux.alibaba.com, raspl@linux.ibm.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 20:07:04 -0500 you wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
> producer cursor from the wire without bounding its count.
> smc_cdc_handle_urg_data_arrival() then uses that count as a raw index
> into the RMB, so a count past rmb_desc->len makes the receive tasklet
> read past the RMB, and recv(MSG_OOB) hands that byte to the application.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/smc: keep the read of the urgent byte inside the RMB
    https://git.kernel.org/netdev/net/c/fa3fe4f8b22e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


