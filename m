Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363194;
	b=0PcazvEZpd6EnIQwh0hjhALrqlx8f7OSX5WIGoVtgvu3tZ2DmoWXLXZmBa9nHgtnZLxt
	 VSffZ/aNJ+W96TJyzExCDlr0pVO2Qwnsz/EZhroYfUJ5CINTHbYc5TYTebsDGmVuqqlOZ
	 W7D65Q8/Srm8sH3qSZ7uP9V+VS9ZW/NRJ5JUgcZYId3nNEV0RvH8OW2OzC/A7l1z9OR7i
	 /et/EgMKvS2mg7ONbOOE5xwQDbxnQpcnKcjGR4tKvGc3VxdkrWygx7ceJ9vvHJok0EsVZ
	 U2gc8gBuTdmdEPrg338K4WZC662CHNObEmZMYWM7bqMtfKOVypbhpC57C2UYNBUeqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mUysZWtJd+QKJtj1/arPvZvz2tgZOv2dBnhvH1DtaOA=;
	b=KELTQyU5N6J1UeFmx/LkXEhMH1/Oh+pROsPrZOu97HIUVDd3vch0+P1DNEfikaMP51jr
	 B/gSkdWJ80FjLHxNadPZgqT9c3F9ew8upo0Oi4D2WKFFfKF5AHPOWj7nM+6y8baRKdwK2
	 3fzAhDO4of3O7xyhw/gxOBLB426BUiQV+xAXL0L1Ul8MSwajCsFnps0sCUWzdT/RrGXDM
	 Eodb9+OxCFVpEtnjHG3ag/zIJmWl+fhlE33G2OtsxUEHkr98k8e4GWlzI2VilnhqcbTZ7
	 FJpM8IzKVqzwiEB+nGjcKBaxIhjjsh7TZfa9Z6VpZBT5Q1DTd3sORaRdpzjejpQu1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtT4Hotv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242F3606A327;
	Tue, 15 Dec 2026 19:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtT4Hotv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E9F1F01564;
	Tue, 15 Dec 2026 19:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363193;
	bh=mUysZWtJd+QKJtj1/arPvZvz2tgZOv2dBnhvH1DtaOA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EtT4HotvMOEJb+mn6tLl+FwVfRoyjSuhqOJGeKCRq/yVZT5RRukWTPNhvz3SEHdBt
	 MlUb412kFzDKAtzNxxu8aq9qvtcX6L2ETORyNKtTvvuCwyfeFqFseNdQnpWY1HGQOL
	 8fsXgSa4+VDOsVSCak+HPyulLv2sA0ELCusVEG5eOWxg70aK8BWYOC7soONpBb7HVy
	 Mr5pN+iC8CrVFWlNH6CtgSOba/grrq+FE83bXKm3YtCzewKqWAsC/sq2gaolx5PH57
	 wAcWmLyoiEIkVGT3ZD95tQyTTxa8QsMaJRdgMmwnBmaLoUEP7pcB8CMZvlf/H+VwL6
	 PNwoR9t6Tr0nw==
Date: Tue, 15 Dec 2026 21:33:09 +0200
From: Leon Romanovsky <leon@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	"open list:AMD PENSANDO RDMA DRIVER" <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH net] RDMA/ionic: sync the page table for the device after
 filling it
Message-ID: <20261215193309.GG32164@unreal>
References: <20261209145029.96219-2-fourier.thomas@gmail.com>
 <sashiko-outbox-258990@kernel.org>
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
In-Reply-To: <sashiko-outbox-258990@kernel.org>

On Wed, Dec 09, 2026 at 03:05:49PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/ionic: ionic_pgtbl_init() maps uninitialized buffer
>   before filling
> --
> 
> commit 90cb8b5a2eb7a1c060422e1a9583c5e4ab281c90
> Author: Thomas Fourier <fourier.thomas@gmail.com>
> 
> RDMA/ionic: sync the page table for the device after filling it
> 
> This commit adds a dma_sync_single_for_device() call in ionic_pgtbl_init()
> after populating buf->tbl_buf.
> 
> > diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> > index e74db73c92464..86dd621223e59 100644
> > --- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> > +++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> > @@ -135,6 +135,10 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
> >  	if (rc)
> >  		goto err_unbuf;
> >  
> > +	if (buf->tbl_buf)
> > +		dma_sync_single_for_device(dev->lif_cfg.hwdev, buf->tbl_dma,
> > +					   buf->tbl_size, DMA_TO_DEVICE);
> > +
> >  	return 0;
> >  
> >  err_unbuf:
> 
> [Severity: Medium]
> Should buf->tbl_buf be populated before calling dma_map_single() instead of
> adding a trailing dma_sync_single_for_device()?

The answer is yes.

Thanks
