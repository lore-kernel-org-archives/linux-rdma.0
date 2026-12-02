Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219719;
	b=HpBPnpK6S3Qj4ye7q5oSrn9yoHPAI09LmWuOzVc0hCSyrRD99TOtDmb5unWCECOEWAez
	 b3UGH4iLjxv7yH2IBhVr4eqTiZ05iBb8vxaO+hq5SWdBmUwBdM/+MnsM4Vy3RA+XV4PeQ
	 qjNXy8upP8ssL0R+lNZRIBn7WFoYSM3ivUS9C9rz06p8Y/TUz3+LcKENJP5jSNw7WEKoo
	 m8V81i/u1Yh2HWBs4igJwuH0hHvcsc9HBeN6OP61Oozo14XKPFAGSYTZSVpI8ULR605vp
	 VBwrfDtgR+0ozCvoq+Lvcu2odskXXHriHWqlyYtCLzOp94uwqADrR0tqZvZ+SZzU6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
	b=046TrcIjaa75jldOmS9c7UXOVAwpbcuCH4GPa9jeyxNQJInpq3HYIA4hh4qDP44HiVTQ
	 bpEeeVq1ZQRaNY4Dj4FssnTRwlcjxPGEiVDmBPieqGa05JjsjZy4FgVcCgxvg60PyyNzU
	 y7ub2Yaq6TFZSN6Iokqz27Oiq1iLuTXzHA8rixlKpsEE/CrBoo+K6ZLcoX+g1Ietn8itx
	 yqczwS706SJGvGKe5MxEWI4FZJtGT5e/bZ3Plsm+0OwGcCB+oDVT/imLgXPfBSfL3XakZ
	 VRGd/OedXctMLYw9Y2K6MuOHxrf+F7D3dsZq/ovoSqgMjZhOZdqTnoWb1RiXSNjVIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jHEA9kGM;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641F7606A325
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 13:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jHEA9kGM
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55ade1de0b4so146250311cf.3
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796219718; x=1796824518; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=jHEA9kGM2rfPureWaTl1xYqQfl3hnix+jGo88nS7fk/+eK4IpJvaI54PlHhFY/Qn69
         ljgSEnBXdyn23OjbBdv58r7kIijJ7Kt17g5/MVkopx8umijw/X+Zxf5JvCnluGI+gWm+
         WW1duuEgLDRbFLa9TKxlkmJdqSqF8JgNybfN6Xp4iYwUajue4VfllilGvoonLsE0QE9y
         P2e6DWcjJ3gNS85LI2QkHO7CdT/LPMmObttSz8DBCTeohItdbt9z+K0cU8JDl6AeJR70
         ba5KrNKZKvXo5599RvkSDK2CDM8BaHcvfmMLAfK4hbfMPg5q6K7aHx4ec4oe6TUxmjil
         uhaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219718; x=1796824518;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=zsbnKKWYdQMWEjT9IUKAQxsa0j5Zf7L8EJnJntq9KQ3vq6vxCX4N9UYY2r8Sc0TqI+
         z2MAeBJr4t1WMsLIMlt43tgFkClsd5mYdkF1HTVoai+xlzfEnCU/BLpXyxVywQBGjYlo
         bNnFgdRbl1rJpqOcj0LKn/6W4fwPoDQ5ssGiSTNjt72poQXM6poUE2L3ov8XYEhTzwoR
         gXVhtohdO8TJxu+zXSnx4Yg1hRD0IEIn+TdIzcAz3LFOmQBjd5bwGsT6Dq3RJt++EANu
         On5jYkwzsOcr0hpa17+59TcmxU6UA0l6p1te9YeZNrpCZ8L0H8qaOoRXPqjn9MMarbvN
         HTOw==
X-Forwarded-Encrypted: i=1; AL+hErHDmzdR0F5PvJVIN1nuumIE8DjJk9msG4f8AGIPeJdcLFavmOkvHZRoiWxa3UZWFdp1NRUxz1kaKF5T@vger.kernel.org
X-Gm-Message-State: APuU4Z/uS7Aj4w12AWCggOGCGXMTTZitjCwJ41w2Y9jICV1xRLqv7gN0
	Dp2YM1Vq66mTH+IIY449lyiBH3orbiDnzo9bFGGcAhWoKFLMw9dc0MBiYpWb+/awtFI=
X-Gm-Gg: AZFdTZfNAjaUaH/9fZkQ/9DExvgFxLxvOhYv0KWgvly3ZtvAjgGD9Th9lkV7wF3jac2
	hl9wJOzGV4XWADh59jFaxe136qK3rclD4RQkaFL68Yf81+uP/xswNGrY9epyw4hKNcO/CpFcqIA
	IC2VlqI2HGKd+EY49wHahkppeJabBkgf+OsnTJg0c5NfEtKLKNbmO/Tc5DzVN9ZxURSjr6m3qRl
	UTrL1nvulThq3PYwSbDMxzk9fbGlF1GBPkUH7QvbTRPgFbZCOVufxuk1iyc6tqTAhnhghmvDaqr
	Anw5j770ERKhIpdVIqSSI2D9zgWZNgz+UKypuMAAgQEINsy8BkLUQCrcYA8HB0caKgSfetfwqu8
	8C1Iev2q0EUb2/GlnZna+pBwjyfWsFe305YUhYxCZok1pt8ce+/OtovmPacNO3jmPmraNWxenJL
	eTN3osfjtz8i7uP6j2UtuCrSWhJG89QI4nn9d4bivFH9KagUCwUke3apiQot8RrHGNEeBghpVog
	WuHng6l+9jzv7bFfkqYM/ovx7pGyZfNSV387iZspC9Nm9Fe5n3WEs3DmcrBF/ZTprnzJRVVLiko
	ItnM
X-Received: by 2002:a05:622a:2609:b0:55a:df3b:38d4 with SMTP id d75a77b69052e-55d76b5b9b8mr723301701cf.75.1796219718275;
        Wed, 02 Dec 2026 05:55:18 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8b6sm342462761cf.28.2026.12.02.05.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:55:17 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYknl-00000003faS-0UWv;
	Wed, 02 Dec 2026 09:55:17 -0400
Date: Wed, 2 Dec 2026 09:55:17 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261202135517.GF351887@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as
> it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory
> management and not the SW driver who wants to use it.
>
> The same is true for P2P mappings where the exporter who provides
> the backing store should handle the lifetime of the IOVA for an
> importer.
>
> Letting the importer manage the lifetime is like putting the fox in
> charge of the henhouse and IOMMU pretty much looses its purpose.

It is a valid perspective.

Obviously it is not what Linux implements, how the iommu subsystem is
designed, or how the DMA API works.

Nor do I think the difference in a monolithic kernel is as large and
important as you are making it out to be.

Jason
