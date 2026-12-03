Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269469;
	b=yDCOzuEqx3tZTegyhHWHsoP3IgngyEi25JZkk88i6/M4/z6LJBcN+ID5ArV+efohgCLZ
	 LfjfogJb6TDsHukVax/+GyfczRSO6Pw4G3DOyDLr1iYbJ3UZhOxT+Y5kBwaWpDygcq9nH
	 idBpEwQTDl22qHLpXZdOeyuW9PafTZZHl0DwIV9r/ZEuXJUlNLQsGaPJ6pOrW8Pz37D13
	 V3CZ+529+u3pCGI5gc83PLLS+XkZ2JrHCX0C7FLIhkBP6sQkzGBmarA8JBR65bYR4fsPo
	 O4p7CAwrFj8uia6cO54Or0XQEb1Vq1qujpXZX3US3sb5ZOy/A05LpEx78/1tcM7u6rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
	b=KlpqWSD2AwB+NUoxrP2Bw3F6PrKt/ilCwpJkFwkc4rJGSKXkLdx3SXbDCfYPWZTnqNUB
	 M5UXe/jf3owiWEe87YPRA656EaZyrlQrUmIdC8TPURTRAz/cyAmzW7Sn/9JQWFSbDrIWJ
	 j2LeHSggVfZyO02FvhT7/+YflzsASA+/PmBqBaCp/Iv7lvMfdLGSW2mmUrkt3826ZUhTh
	 FHvbIpqhw5/TC3HrHvCLri46liBFLzFk39beeKS92l06816dLjlmK+3lNk7zm2kDxMpdr
	 PgE2fHW4hvatR39xzmogY6VXb9NTmF++DanrHHr76Md6kaj2D2MN41VaGq7lbi0+QKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvIhwPKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86644606A32F
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 03:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86644606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvIhwPKM
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d556c05dso2736266d6.0
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 19:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269468; cv=none;
        d=google.com; s=arc-20260327;
        b=Wu35zNg5WByVLy1vygF7AuFd1+j/DFlTdTUhgAKJB7K1yhTFiqQprA1tlNkCdiCLCv
         ixfc5WQKDbOImhpHVE/xdm1uENWnVoCtE8Vsz21oGLzOSe11dqKg0v0Z+h8/X6gFMnH8
         FyeY6ch+puM26AtpqZUFMMPgx5yDFwXpAO7Lb1NodpebckUVEoNcrjKKpo71AFi3lRaX
         cyVsP1Z3O6OKIok4qP+y9CMwAgfk2HT9iVoN3b/qcRLvTld9Ytb/ezjtgdGuNzr0TNuD
         IHxxKupelhy5VMA5JR7NZKdXIZn+WgdLuJ4k7UEdyKWiYn5Ty1MPA7vPLRtTTBpeHBa1
         4Ykw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        fh=Oc9Z7BjNWWEn2Og7lZ2K5EfNhhP5uZnH/P2T0zmccOw=;
        b=gjIvxrN/uceZVZSIXqgcTMt9TenzLNkcxRcJbhUDFmSFvMAvSXkN5QLLRBdSHrbtC0
         vaLH6NIlQy6Yz6sCgbOfyc3IjZD6NFH7ewxWKZnadQyduI1dIFyaR6ba5AOkXiYxE5qc
         6KKvYbTTA4Kdx9c/fns+UqSf5E7q01RAlOloAg26zv3U1K+FBbXyrPfmv9tdibi2HxGt
         Dp+IyR+uJsmR6T7Re6zPsVQhbfw1SHMj7zYnuR474FjjRUYiyckek6mQxxytztRs3LdX
         CsnUo+zyOIq/ipaYErEE3NsBIxqRjwSVdcQYmiOSJ3h86I5h2WKimWiY8Xo6cbc/bdq9
         kd6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269468; x=1796874268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=NvIhwPKMaUs5MqZH3cr+mxW8Wt5x3aWT5KEziDEYnnaTdNGJp+lYOZ1hBlQxJdy2iM
         yYXxyojBUNhVjsxr18bq877gBhRUqbGu8yvDMq5OI2xvSKogHNdaeSzuFbc5Y/wLzH7L
         3EHIuSZ7JAxbiJks0ZvaIva4k+rmUBaA1fvToAzVyP+SbsVEzOdLWyGBr+Uunp+++gkd
         8vw6LM+FN4MW1h5oRSb4NDSySnaOLpCgzKTE0rze/6pt8AB6Lp8ghnsd/BM7iRLg9n4K
         KsH6NnKKccL8WJm9TUP+E5ARQxd5H79dLH07MuIMBV4AoDBilBxsMpiLfNjTdlGoo2S8
         XW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269468; x=1796874268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=xVqSLKd8wSmOtlmFLK6PFq3epupKOj2fDmPZUlEs90wThEqVsXn0Tiz9PbYRUurwlr
         qpaFQ0/QNsZuFNYtQ51F9V4zioJ1+AGblyaETLsHaohIjKW+6/2cT+9/7jdUtw3mgQCW
         hEFTwmN3ojFaiwgf7MPyJFEt5V3U8yeU4PsvFqC1h4RdtyheKFPa1DwyobuSyqHqzXqX
         lPXNYtvgzVtw5BL9bWY4TwWUtlJsSDLfuLFwD9sCMhohd9+kbfHiMISt0BzScSpRTPs1
         7Phoj+43TRfUt85H06KXLIxja+9CM7w896q3Ft/HfMCFyKHawinmDIlWvTgOX1HVNxQt
         rQWQ==
X-Forwarded-Encrypted: i=1; AL+hErHvj9WaEKkl/tuODYmEZvtzkSXDWKKMMYzZXZlylZJ8PFl39o4TRG6GYES2yI5HGuzCS63fyDYVxSCZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8CMU9eigirllbTk/ac8H92GBlIdtN+q7hxlzq3PY38/noHdqWN
	RC03N5LKtY1qRxYpS6J+6jWw97AfZME1+P/+ssm3QVbNUHOFWexpyhb3gPsMEmbaBbf/EP9hhVU
	vP+fVapT5IeJn5zcty5/siZUM2NsW+eE=
X-Gm-Gg: AZFdTZcBG2C5vMFVLlmiIL5ZJhqCOeQlT/o/FP+lN+vrrGKyT7gJUyJmEM7NZSpbxLF
	ySBS/P4NH1fyLdyXjhLwGNoSCQU686qgaIa7e6H6ido1GrJbxq38qykRGETdui058pxLWKRUHOM
	7Qar+2dsdnjaUsz6FjRtN5KgkDaMUVZqdgr0BKP712XHN/Hpy4FPSejsV2hAoX4LkUouLvSmRKb
	d3RvjLULDBg0eq1sH+XCnrzyTBEMaEZCstUeGPJ+z7ln0bJLhdqlz29qfyO7uRcTvJJ6Y05Wr9V
	Z01KkT0AJv6+jlN6IZAo1tn+QF8IvMnYPrppvligLvron3OCmvVoavGDjj4IIJotAu7/cniNdRP
	Ib/0+jK1lMA0Okzoc7SjiQFA3VlOmTjrNSVfyErG4aX3PI0j2ajdasZa2YFRXTLcssF72yY6OiP
	ah4G+GvXS63dZ2LvF+cTakcQX3bFnClY1/la3xEEEfy3c=
X-Received: by 2002:a05:6214:5094:b0:921:d0e:3980 with SMTP id
 6a1803df08f44-921d4eb0151mr14429346d6.13.1796269468439; Wed, 02 Dec 2026
 19:44:28 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca> <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:44:16 +1000
X-Gm-Features: Aa3M54pUYf08fQcYa_D-J-OlVrO0FtdSRPbl9GiGWA6EOIuUbu92-VG2u9Mq6z0
Message-ID: <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 13:54, Alistair Popple <apopple@nvidia.com> wrote:
>
> On 2026-12-02 at 12:41 +1100, Dave Airlie <airlied@gmail.com> wrote...
> > On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> > >
> > > > I think this is clearly where the divide is. I'm with Christian here,
> > > > the exporter allocate the resource, then it owns the lifetime of the
> > > > resource. In order for it to have complete ownership of the lifetime
> > > > of the resource it needs the ability to remove the resource from other
> > > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > > should have all the information necessary to do so but traversing a
> > > > list of places the object has been imported and a method to forcible
> > > > unlink it from that side.
> > >
> > > If you change iommu mappings without telling the driver you will
> > > create data corruption as new mappings can fall to places the device
> > > is still doing DMA.
> > >
> > > The driver MUST be involved in any reclaim/move/revoke process and
> > > DMABUF already has APIs for that. Managing this lifetime is one of the
> > > main things it does.
> > >
> > > I don't like this notion we can trust one side more than the other, it
> > > isn't like the exporter drivers are amazing clean things either. There
> > > is a reasonable level of nannying..
> >
> > This isn't just about trust, it's about lifetime and ownership. If the
> > exporter owns the resource, the exporter should have all necessary
> > information to invalidate the resource and give it back to the system.
>
> It does - that is what the reclaim/move/revoke callbacks are for - to tell the
> importer to stop using the resource and invalidate any mappings it holds to the
> resource because it's about to give it back to the system.
>
> That necessarily has to live in the importer. Take for example PCIe P2P - there
> might not be any IOMMU involved, so the only way to tear down the mapping is to
> program some importing devices specific MMU (or stop work or whatever importer
> specific thing needs doing).
>
> > > Importers are expected to unmap. I think we have to consider any one
> > > that doesn't to be broken. You can't fix broken with more broken
> > > things like force DMA unmapping and hoping that there is an iommu,
> > > then hoping no corruption happens to crash the system.
> >
> > But we should allow the exporter to tell the imported to invalidate,
> > wait for a response and then have the exporter free it. What the
> > importer does in the invalidate is up to it, but the exporter controls
> > the resource lifetime and any things bound to it. If the importer
> > fails to invalidate the resource then that is a clear problem. But an
> > exporter can at least control all the mappings for the resource and
> > tear them down without leaking things.
>
> I think we may be conflating two things here - the importer contract and a
> method of enforcing it.

Actually I'd forgotten one more point, we are just talking about the
closing down end of the bargain.

We also don't want to trust importers at the setup phase, giving
importers the physical addresses had led to problems in the past,
hence we why make sure we remap the pages through their struct device
before giving them the dma_addr_t pages back, it means the importer
can't just go remapping the physical addresses and bypass any iommu
etc.

In the past these have been buggy importers but they have happened,
they weren't caught in review, who even is on the hook to review a
dma-buf importer in another subsystem, like I get Jason isn't going to
write a bad importer on purpose, but the number of groups that can
write a good importer on purpose is small, it's more likely we get a
bad importer by accident. The resource belongs to the exporter, bugs
stop at it and anything we can do to make importers not open-code a
phys->ANYTHING else is worth doing, because it's clearly been broken
before so we are just opening up bugs that we spend years squishing.

We don't worry about bad exporters because bad exporters will get the
bug reports for bad exports since the pages were allocated by it.

In that sense I do get the "Switzerland" idea. But I still think we
should lean into the exporter controlling what imports receive.

Like we have a flow of
Exporter - advertises a shared-buf available as dma pages or iommufd or whatever
Importer asks for the buf under one of those categories, hands the
metadata to the exporter (could be completely opaque), exporter hands
all the info to the swiss border patrol, it returns the necessary info
for the importer and it gets sent back.

I can see this working for the common cross-device ones, but I'm not
really sure what to do about transport specific things like ualink or
protected VRAM. Since who would write/control the swiss piece of the
library in those cases?

Dave.
