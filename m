Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014457;
	b=vMbnWqwx1w+mzzV1+O4XB/PSqNAX6VJpErWubZjelHUgey0Lfpjty1LlLTNTIMGtJTv+
	 EoB2laFPirJ+EI6aydP7F02CRAaRAK/g3FZynuvApNOlAzlSAO/BcU4bfC3kQJ8TXYZcg
	 TpNZa/w267ZprGW7SNggbfEq2byK4y/DsqE/4p/7dCreNUGbaxQfmTcV56Zs/lLf7XiWZ
	 N3zhRwkakfbOh7mIXZNyn+75yxC4x5XpTyt51tr0d1vTWpas5ijjJrF7LxwMnnb+RrA7D
	 p9eJAlbBUzkw6w7fbmC3OO1zxLQvaeHVp4m4PPJ9vjL6aQO55vd+L1DO8PGF67zhSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BC6vTsdhtRbbEjr+ib+5S6BejJKFYob35ByeprjF4xQ=;
	b=tzcW7AQg6DuotErFyImS3UiUU3TnVMuGql3UdrfoXlXWn0VtxmSkUIFfWRD7F6MN6xfH
	 mpV5mqy8qmRIFLEyU6KPtGMSwEmuCEX11H0Ehm/5CKfFgOfq02SLHc+2tNuFFSnr2uC20
	 cCo1n2j8M4dx8hpXPKEc3P8GxkP1F7oAHrcLlvVzXXbvikAaReit9eBggyIwQcENfI9XL
	 i4YrUiOWJ1K8bHKbloeijFbgGZcrxhctXmMblpKsccmCXzDEEOQm1iEPNWGdmatOs6Pj1
	 P98ViffBA/y8GRxh6U34qwAPpUYFYxJPfINZQdRN+yD63OvhD4v+CcHK5ViMjeur43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLCOoPuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E719F606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 08:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLCOoPuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0DD1F000D9;
	Wed, 23 Dec 2026 08:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014456;
	bh=BC6vTsdhtRbbEjr+ib+5S6BejJKFYob35ByeprjF4xQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FLCOoPuQJ24v3cG8bEXKGG8/zi3RzyufsxhDXNeSPGhSi/7uRlTxB1YWukxCre5Hz
	 ilCqX3jmYwOpg246A5TeTnoNgyzvh1pLR34zzXVI7lLIhHohY2FxIdJf0VWJHaQL+H
	 6F8z8APsLphYI8F0sjAsQGoD6eqmYkMTP3R28hHGKy5hXRhBkkRttCHVOT8YXid8Hk
	 AONY1ssi9DQnQlyw0/yHEOfgrj8uR2Xk/tDITmVvljpZa60SH8ssw8No9DbgXFKGdW
	 AcmO8svO2V01N5y9dgirX3exvy2qxYm0mKe/AmTyjeH4InY4NJ0u2z0URkxZkGeEQM
	 RTRAuThcWbYpw==
Date: Wed, 23 Dec 2026 10:27:33 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Cheng Xu <chengyou@linux.alibaba.com>
Cc: jgg@ziepe.ca, davemadmaxxx@gmail.com, kaishen@linux.alibaba.com,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH for-next] RDMA/erdma: Request only the used PCI BARs
Message-ID: <20261223082733.GB119829@unreal>
References: <20261222061517.8246-1-chengyou@linux.alibaba.com>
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
In-Reply-To: <20261222061517.8246-1-chengyou@linux.alibaba.com>

On Tue, Dec 22, 2026 at 02:15:17PM +0800, Cheng Xu wrote:
> The driver uses only BAR0 and BAR2. Request just these regions instead
> of every memory BAR exposed by the device.
> 
> The exact BAR-mask check is unnecessary for supported devices. It can
> leave regions reserved when a request succeeds but the check fails.
> Remove the check to eliminate that error path.
> 
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.com
> Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>
> ---
> Note for reviewers:
> A local Sashiko review pointed out that this patch could skip a required
> BAR if it were an I/O BAR. The required BARs are always memory BARs on
> supported eRDMA devices, so this case cannot occur in practice. I am
> therefore submitting the patch without an additional check.
> 
>  drivers/infiniband/hw/erdma/erdma_main.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
> index 49dd79e7fe51..c5dfb8109067 100644
> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> @@ -262,12 +262,10 @@ static int erdma_probe_dev(struct pci_dev *pdev)
>  	pci_set_drvdata(pdev, dev);
>  	dev->pdev = pdev;
>  
> -	bars = pci_select_bars(pdev, IORESOURCE_MEM);
> +	bars = pci_select_bars(pdev, IORESOURCE_MEM) & ERDMA_BAR_MASK;

Why do you need "& ERDMA_BAR_MASK"?

Thanks
