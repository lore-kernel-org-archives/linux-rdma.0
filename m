Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894604;
	b=jkmj8RBSlUgKIjWmnTaH9WyynBMH0C1BCbloy+gTFvBhwHVWrqHSRtmiUjfrd1r8tKxG
	 WDKaIZC6KDW0TaM0sxShXsT70EIcTUguSiClU3AhxRbTj06KOwz2c320isoDsNowbCzQO
	 R/XmdcM2KL9jt1nP7lDiftyeBOgZcLfVPwlV/ImS+IWDJf6+KTL19FgILru2K2UK7yend
	 Ojfc3iCZ2xdcjXkU0C0TGTchaXxou9w3YJpYrh0r7iaIFIGKXMws7LtMmx0aZ1PIRDqZs
	 JDIpUsUCSZOZLLcy8gyBEVLtmDLZeRkXTxLcSp7XFuYBish3uFrJ5RPHhkD9HcHValQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gMksC/K6/tCdQMZgdwqXkCtHQCq2GpVBjCPeS3XFSus=;
	b=gFtXN26Kr1VhIFQW4JORLtMJNmcEGLrmqwDS41djGpIpHx6QNWn2KdYS6vxTXT4KjZeg
	 Nz73B2GglmitAg6ngKfv7TQLJ9RT/Y2vquDcI5yjp2vTJZjOgOcvXfoa0E6FRRlG6+T8H
	 biVJ5oGpLF79lnQeow5foIuDdNrewA8HIwR6aGgvgzjuy6CHPgNDNBwvGKfuxIbfZOveK
	 4nkQ/LHXr6nS3r1eQvpqv+dejKmcXzxMcodPZOZK8Opujvvz43qYcUS8AawsM0Itf+ZEp
	 lPvZPQV9PcvvmY6SxyBwPAvanKsNE1tTqn5O7hhv01vLdscuAPwZ7RIBlzzpSyKS6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GodQaS2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6284C606A31D;
	Thu, 10 Dec 2026 09:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GodQaS2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C82E1F0092B;
	Thu, 10 Dec 2026 09:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894604;
	bh=gMksC/K6/tCdQMZgdwqXkCtHQCq2GpVBjCPeS3XFSus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GodQaS2Jgf1nMv46fz/xhw5bKAYbVg2ii0C33wkInXDWOJsmj6uT1cKiRUZln/Ngh
	 UVPKbyVJdCeE8X+DSAK4I6tnsJ24D3l9fuPT3p91r2ufmDsV3LJGeFTBdFZbeYdYvx
	 r8XD+rFn2o/6MqFNj5+j5KPldI8pgg2o5wENnPFHNymTRcaU0t34m0iisyq7OiPGKH
	 wIXWRAu4hqGK4Gh/34EDTuN6gWnv3uhDFsNd5Rjgy6E6uKQvd2tHT+TeVuLhmvegX9
	 QS6Cn9zcflw87KIT3IlbCr9r2DBQwg8oNaJeyOotP0tJE4vrreDlVVXAs1d0ouCE08
	 Q+pVWLUrDoJbA==
Date: Thu, 10 Dec 2026 09:23:16 +0000
From: Lee Jones <lee@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Jacob Moroni <jmoroni@google.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Michal Kalderon <mkalderon@marvell.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	Rajesh Borundia <rajesh.borundia@cavium.com>,
	Ram Amrani <Ram.Amrani@cavium.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Sindhu Devale <sindhu.devale@intel.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Yang Li <yang.lee@linux.alibaba.com>
Subject: Re: [PATCH 00/10] RDMA: Fix 10 critical bugs across bnxt_re, erdma,
 qedr, and irdma
Message-ID: <20261210092316.GZ12361@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261209183226.GC1817689@nvidia.com>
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
In-Reply-To: <20261209183226.GC1817689@nvidia.com>

On Wed, 09 Dec 2026, Jason Gunthorpe wrote:

> On Mon, Dec 07, 2026 at 11:50:58AM +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses ten critical issues across bnxt_re, erdma, qedr,
> > and irdma, grouped by driver.  The fixes cover SRQ SGE and resource
> > allocation ordering, device init error cleanup, umem and user CQ
> > validation, QP XArray publication ordering, double DMA frees, QP
> > creation error propagation, and IRQ affinity teardown.
> > 
> > Lee Jones (10):
> >   RDMA/bnxt_re: Allocate SRQ SWQ before creating HW SRQ
> >   RDMA/erdma: Check ib_umem_find_best_pgsz() return value in
> >     erdma_mem_init()
> >   RDMA/erdma: Validate user CQ buffer length in erdma_init_user_cq()
> >   RDMA/erdma: Reserve QP XArray slot before publishing QP
> >   RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
> >   RDMA/qedr: Preserve error code in qedr_create_user_qp()
> >   RDMA/irdma: Clear pbl_allocated after freeing PBLE on registration
> >     error
> >   RDMA/irdma: Do not set affinity hint when request_irq() fails
> 
> I picked up these ones and dropped the other two, thanks

Thanks Jason, and no problem.

I'll take a look at your review comments and follow-up if required.

-- 
Lee Jones
