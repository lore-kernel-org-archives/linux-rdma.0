Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775219;
	b=23YMMHE/PdYa3BfbGHTxrYyyiTJgDVXGFYjO3+ai09eYqslauQfRj6WXOU6pzlaZzxW1
	 IcRU2TnpYtsGRyOBIO6EaFoRfKf9OWtOf8ekL9pk8lTxUM7g4+gtGLmJzEWDPmcVkPKjJ
	 UyKggx5yqDpXy1aJGw5onoA/6tpDxtsddIxiiT3VM0Hs4sb6NtJmbaeTs1IdmwpcfDdl0
	 oUgZbPI1fxNg7Z6KiF82oEKBynmxktm9nJU0t2+jTEgKHCm8fCuk2pmrXUf8v5c3kdJf8
	 FgfnPJurJ0cE5NNqJAIwsDTShko276kGFCsLQxpkH1Dj4ozPf1lJ3zmWBbhfZKB20+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fi75fTDf6kASowFlfWYOeKeL/xY/K+hDW1Sg1i+jdBM=;
	b=nX1GboQw/ru22ggRwimXIFlZRD4+Tj42jT4xFgeDfE1OwHhCeLeMyLviEngNKimAGL0m
	 30FBAC/qQysHx4hD0LVlRW5PHHAraNvjuKPTOr/fybIv1NGEdsCh/m/tRrC0ZolPT5XmR
	 0WZwsnVR2TBAnqr1XFqOoMaAw2L/RJYA0EOKHlia44cKkzJjK/iz2lf22FK3OR/xoHeJ6
	 scBQj6ddb8ZSLFFqJxYRRgWpxf+dfhBNISa+TdeKAtPjQaDCEyTmQ410RxhsIUUYa2pdW
	 gC3uLNxw0wYjwohEjFdTDhspJlCG/RnSRN7DA+1j466jUhUPPRQjSuE187gEmigaGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVY5YVCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B670606A32F
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVY5YVCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750CE1F000D9;
	Sun, 20 Dec 2026 14:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775219;
	bh=Fi75fTDf6kASowFlfWYOeKeL/xY/K+hDW1Sg1i+jdBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LVY5YVCRBCdDHWyK3R9AyHj1R4DoQu7vSqLHNODri/hxWRGOzc33PsAh1AxXs/WDZ
	 Hh3JBZ/ZrCZHHrcy42kW2CIaPxknqgl9Xa4PMYA8pcD08wd9Y8ZSgKMHyHIltWNC8T
	 EbpiFjHPW77lTbXjNZr9MbvAKVFOBXYpaj8Y2quaw7+nmE4xAXrRmpsd24fBgwLv/2
	 XQqbs7IWmL53MsP8uAgHSmzmE+iLjlUnuR9zRwB9PlNZWJMQW9Gj1PVh8he18ezA5J
	 qEwccYB/u5wrz28u80w5UrN8TNJljhG0gZTy2HFjCm95P6Rauhwj2Wg+Xb80IKSxGL
	 zSOBYQJ6e8zOw==
Date: Sun, 20 Dec 2026 16:00:15 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Junxian Huang <huangjunxian6@hisilicon.com>
Cc: jgg@ziepe.ca, linux-rdma@vger.kernel.org, tangchengchang@huawei.com,
	linuxarm@huawei.com
Subject: Re: [PATCH for-rc 0/4] RDMA/hns: Some fixes for hns RoCE driver
Message-ID: <20261220140015.GF21659@unreal>
References: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>

On Fri, Dec 18, 2026 at 10:23:37AM +0800, Junxian Huang wrote:
> A few recent fixes found by AI code review or real tests.
> 
> Jiantao Shen (2):
>   RDMA/hns: Fix potential buffer overflow in tracepoints
>   RDMA/hns: Fix SMMU F_PERMISSION fault on RQ inline WQE buffer
> 
> Junxian Huang (2):
>   RDMA/hns: Exit rereg_mr directly when MPT destroy fails

I merged these three to -next.

>   RDMA/hns: Fix hung task in drain QP flow

This needs to be resent.

Thanks

> 
>  drivers/infiniband/hw/hns/hns_roce_device.h |  1 +
>  drivers/infiniband/hw/hns/hns_roce_hw_v2.c  | 81 +++++++++++++++++++--
>  drivers/infiniband/hw/hns/hns_roce_mr.c     |  6 +-
>  drivers/infiniband/hw/hns/hns_roce_qp.c     |  4 +
>  drivers/infiniband/hw/hns/hns_roce_trace.h  |  3 +-
>  5 files changed, 85 insertions(+), 10 deletions(-)
> 
> -- 
> 2.33.0
> 
> 
