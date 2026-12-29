Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547578;
	b=L3EmYB75xr2PlGiAh7gFZ4lveiykV8E0jkIv3lNdH3KGEpvemcAfqWEF32RN4l16bo33
	 sv3MsuWBS12jfhkUib4qUPnaTUBoC+I88wAbEl78KR0bSjPGWD7jViaz6F9fvddL+++Cg
	 0Winryn/ee18FAL/9ujVmSUfvPzOz92WgiH0lZECnHJJ980uE04vBOYhnpcOLbK08MFTC
	 Z00SyIT/Fwp55EB5OXF19w/rL2EKFgbn6XQ8GzBC34sLUEoes2xt0JhBF/UOwwX8Hh2ij
	 WmCos6oO/R3BQM4xRAatGayYu+iulv4PDGuHHwmNJinUv2Ly3hf5Cjnh+zXZZeu20VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547578;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3HDswBtkQxixh5H7o2kKgjJaZCzXi4g9SNc5p24/b+E=;
	b=MmxP0R78dJm79i1q/EnxoZx1LJsVgR4uG2FhxUrNmX6hIm8LeYEnybLHEHRVo2qgRCYi
	 UWikrrpx5AG+s1pt3oVUgylSezanJEmVjZxVoECB7876J3fOiiWCANHBxKCsaSHly3aGP
	 hpHT0z+qsYukSLb4zffmvABLTgzi8Nqod5MolpK2yBjMROYC7y/4R2LDW0FOTbmDXDQE4
	 olWlmA4YyIrzP3KaiwgXy/Hchf+ATbsTHQ265GxoePJiRBTFcpIIkSNX8L35jQzrGx/K/
	 24YIIP9kz9k+o3GzDFLp7JjwPBZsu10Dpb4i933v8Soj/nn0oAat+B3iy3ki/hmMI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFgNvDBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFB7606A31F;
	Tue, 29 Dec 2026 12:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFgNvDBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26D1F000D9;
	Tue, 29 Dec 2026 12:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547577;
	bh=3HDswBtkQxixh5H7o2kKgjJaZCzXi4g9SNc5p24/b+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gFgNvDBSp+VM5noKpFCSmGitCRy4wdv1+K03GwBbsLS9A8mR5Qk+C147KeNWdDuEt
	 x8I8u6O58aJr9bNPkcIuWUbCmZ+q7Vvy3nmyuR9wE83jNeCnWS9fH1hnr5PaKoVQDK
	 iochoUw7DYZlPJ2SEvhxxbpWZbr2QfFsF3WrXQZCTjQk4d31Zd86I+0FiGOHVgGtFo
	 lZhoXNURoRDL0JMYJBJabpU/A49w7ZiWtN0BG+dHiLeNEQ5H9kHbH7HV0QAMfeWCfU
	 aS9ebCp6KmIHOU9TM+47OjPK8wUr4illTb+vjMSRA7E7JUKGFA9OnRplR5C9q29NFV
	 aM4tdgU+7BlxQ==
Date: Tue, 29 Dec 2026 14:32:54 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in
 transmit work requests
Message-ID: <20261229123254.GD20225@unreal>
References: <20261222044323.48920-1-evanfengff@gmail.com>
 <20261223112720.GE119829@unreal>
 <20261226212946.80462-1-evanfengff@gmail.com>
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
In-Reply-To: <20261226212946.80462-1-evanfengff@gmail.com>

On Sat, Dec 26, 2026 at 01:29:46PM -0800, Yifan Feng wrote:
> On Wed, Dec 23, 2026 at 01:27:20PM +0200, Leon Romanovsky wrote:
> > On Mon, Dec 21, 2026 at 08:43:22PM -0800, Yifan Feng wrote:
> > > siw_check_sgl_tx() leaves a zero-length SGE without a memory
> > > reference, but siw_tx_hdt() still walks it and dereferences the
> > > NULL pointer.
> >
> > IMHO, these zero-length SGEs should not be in the SGL in the first place.
> > Why do we need them?
> 
> siw does not need them. They come from the application, and with this
> patch they are removed before the transmit code walks the list.
> 
> For a user QP the kernel cannot keep them out earlier. The send queue
> is mapped into the process (vmalloc_user() in siw_create_qp()), the
> process writes the SQEs there itself, and siw_post_send() takes no
> work request for such a QP. siw_check_sgl_tx() is the first place
> where the kernel reads the SGEs, and that is where the patch drops
> them.
> 
> I dropped them instead of failing the request because siw already
> skips an empty SGE in siw_proc_send() and in siw_copy_inline_sgl(),
> and mlx5_ib_post_send() skips them as well.
> 
> I can add this to the commit message in a v2 if that helps.

Existing v1 is fine, thanks.

> 
> Thanks,
> Yifan
