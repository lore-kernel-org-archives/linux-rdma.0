Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619519;
	b=pg0w2Bs2A6zijoNJJmx5owXCpe3tcE0LBtKPrV0AtiTUqkPBQdXvFh0j5gGQK1kbhL1N
	 FrM6iOVgfGI6qwWIEi2D4fr+ecoHYo8mU/UY42kSEMYAcuUiA9ZzbzgrT6ZiKVYayTNKa
	 8VXIu3awmeH8zkETpFNElBvOjm2sGQWwH5wyXfAnXv58sTFaEZIhlcZchgfy08ek1o6Y9
	 bRYUJGcEE/Gvtxgxaq/c643F0YNgHEfabCSySK/lw78BFw18eVKFdk+8jmT0pjpiaxQIk
	 7WCv51wpIFy/UVJ+feNCMifpgWvTa4t1GHylWhfuSU4FrL6ZPEX8Fj5G4rKPK1js5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2KQk6fNEspM60mBFMjgxhCjXAFku+JBkEtz+4WS1YTk=;
	b=gyzoCW0zgwG6S0FQ4avgIohoqnVhXf1mHFUX0yWpKx5tAYiikn3sE69uEA4vXxxKYXM1
	 Gbi8Zme0me0mUkmtlly3MwWhwMQM40xiR2UqfS0bBqZIeHjoyuhs9YOo4HIm7UqB6XZiz
	 PeSATGRdMNezwp3XrDmz89x8NUzUZ4seKf575LOFJlFSQbKl4gmhv2IEcfzMiMH9FmSS6
	 P8hCl4xG/ViYcxnhSKFavPL9d0FJmKd6xzN5M2bvHSTDIu/jd5vSei3IxG+P4CLKWbRXP
	 41uDbmi/uOu//1tPTPR9ho/o8CU1vuwviI2Xkpv6t/AWQ+0kST6ymakRtytY3hWh4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGDCdgRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8971606A335
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 08:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGDCdgRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2852C1F000DE;
	Wed, 30 Dec 2026 08:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619518;
	bh=2KQk6fNEspM60mBFMjgxhCjXAFku+JBkEtz+4WS1YTk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bGDCdgRKLTDgkEFk/oeqrvg/0GziXkZQsHMzwqINFgsIeq8XZGK/lwHXM6N15zOsq
	 DLWCX0It4InB4Vb/XKYsgO7yWskzjmEMRjw0IPbLniAfEGQffyCM4rhfZof57r52tr
	 oy+6XYTYdWvtPal22Hb3X+h/fR8dMbs2aJMthqzmhtxnSD+QrXW7o8laNKsy5TIJYQ
	 gbOjoINVC2vidfBsEUyqvuZJNDFMqVQh9TAKRXJH1pfH9rcPLNXDrUOL92c+I00LA0
	 RIdaDHC1g7wZl9tcNMxUMPbQYHe4Ea+Tl98W04Otjdyy1IoEmRHlQI9mpr60mQXdPL
	 QPw2CWAUsaMRA==
Date: Wed, 30 Dec 2026 10:31:55 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: linux-rdma@vger.kernel.org, Nelson Escobar <neescoba@cisco.com>,
	Satish Kharat <satishkh@cisco.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH] RDMA/usnic: Serialize final PF put with discovery
Message-ID: <20261230083155.GG20225@unreal>
References: <20261227.bug84.82ad9fa4fddab480@jaeyeong.cc>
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
In-Reply-To: <20261227.bug84.82ad9fa4fddab480@jaeyeong.cc>

On Sun, Dec 27, 2026 at 07:33:18AM +0000, Jaeyeong Lee wrote:
> The last VF can drop a PF's vf_cnt to zero before
> usnic_ib_undiscover_pf() acquires usnic_ib_ibdev_list_lock. Concurrent VF
> probe can still discover that PF in the list and increment its zero
> reference count. The release callback then removes and frees the PF
> while the new VF is using it.

Please refrain from sending patches to the RDMA mailing list until you can
reproduce the issue on real hardware.

Thanks
