Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175046;
	b=3ONqTxnokycCJVE2IeeWKvu/PmBbFpq8ZBwshFbjwNWMj0ylKlJMMLRNQPyw8cXg6+GL
	 CvMCZ85H4ndeWfSnK6A9u2G87ERWI/OPInAZRJeBCv8UnEw/+bxQibmHTnnQ7drOKCKnW
	 pNiWgyzCKf6H30MaBb9aTshA+aNBM1eupYk/6rphfFqoqqG4PHf9q2IOV4uwM24I/bpM8
	 yaWdvbMm7SaPcnltfStbKZfUGwMtR8Pn4rrHNB9Swa7Po7W1SnnD49wUZaAw9Wbo9Bhqj
	 HaKwdEmGn4PXRNtR0vUs8yHeJyKBqfUztqeDSrGSQ2L5Iu3QDoYrIGd0AS/uD9ioCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
	b=inHi5bL8eHeebsf0xrCPII3K3DCpVZ/3HbuQBuj6dsLAic46J4eBok5I1OJNg6s6iUK1
	 WEEU2lJ3dbDSFTlx+MWJk7m34WmkXuXU4E1GJLUbrVWr56hWny2/bdKGDJQTdWCkaAHp3
	 czIUNJzgffvLHJVQckyYWQW3QPmHl4fvudZpgLay4Q4+sUH0oy+hmJAP5S4IzWCJQ15BR
	 n3Lr7la9b8t0cQWBVcp6TZJprC1D0PFWfi22nCSS+UlobJmjWA7FQVRjAUjIpp9B3Ma2a
	 tsbGYnK873xfM0rEZhruHP+P3R1sRFF23+EKZzbs87PHLJYI3rWOojrVJGVmAEfKFaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=RzGJBypn;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DD7606A329
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 01:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=RzGJBypn
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5495d549924so129856921cf.1
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 17:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796175044; x=1796779844; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=RzGJBypnxqUv0oLWpqeWbyZhnXKki3Bbo0OWHBesxF1n3n2peOuFhjdqT9hvMklW7S
         4JULiCC1zoups8kyhXvOvshQF502u6Y9a58zt2zFk/Ak+P1meJmuwbDADvI9ARfcMKBt
         gPJCBhz7lnlnPEv2SO4LQIUcwdDEnLvHpngOQlbQ3MgbJ8YwTK609NNYJQR1LwbNPsP2
         Hu835z3vbSQlUmlc3Kmr10Vju6MOA2iHQDlcpIM4hM8uHrxboFB+9B+edZMOhWzhXYxq
         jBmxgfIyoHGVBrc7RGF3TlK8NgQpThjTnx9GF8/cAs5fAG5g3ms7t44u7aTNSfSb/mxx
         dKtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175044; x=1796779844;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=vmZFn/0E2dssQy2sjo3zb26bpSATVMKYz0xmdd6W5XehdG3MaCEQkVKnqz8fl8d8n0
         ohwD4ERG7Q4FSTUg29NJT66WfzvEZf7EhWtxgrwmc+5DKc1lStSYq8Xo8LXsoZE0mtd/
         vWpSrFGXDa5i1IG/0UlCd4+uqD//cdynLeQ3MXxIxY+44U/FFUOodTg5f/ozL2LcSiLD
         9Lc+Vvaxzd8bP88g7oM8KDMNWquKeNx97h9FefrSeEwBq5zheYBXFbwpo5XI3RBl/xS9
         lanXr+60Dm5tdZqVmA9BCJNB3NX/V39bkLXubX9or3cj7ie/t91orTlMAi/oT347Qrcs
         RTbQ==
X-Forwarded-Encrypted: i=1; AL+hErFkcab15nTGqPiNz1wC0npUQ1AKDnB2MLORl0kZDokUYxGa3VJvYeYw9WilEiLN/JywnvTSQq69S78X@vger.kernel.org
X-Gm-Message-State: APuU4Z9mVtA9hO/Aa1zTRtUyVFqTCazwvP54JkQ4RMaeQeXZck+d+RoL
	qWWt3nahb9rEzdlUQdXiBKMZPjh1ZhkWGViv/P+G9+fonx6KkXU6AUjJr02TFpzue3E=
X-Gm-Gg: AZFdTZeVmaymPHsTdaySuCKIAQl/3N0auY5ESUj1pmVM9kMVaMFFoBCyBakjuM++hps
	8wb+dUdn4E8B2B8g+DSPsyabJqflog+Cwx8OEU5uebRALPMcbVU0wV21tKlr/w0yJnUFh2D4MuF
	uUGwP6Qj3OSUKsik0xRg0rFa+Lr/mDfjTl2J2zy130ktSo5FVhL09gr65tEdrIyI48UYQvec/Jp
	zSZm4Tyg5v/sWOh6kX2gJhJJzL+Ihq895h2ccW/TR74ND0GXxVk5zyaoIPsK+MXhiyRBG8Jn6EO
	cffIsjEvfvGPjMZF/jXeKso/HFLF7ecKicocYXStoTeS9k1jyHwVWBYtdp5WsC3a/SBQ+I8bdeL
	eqcf0HUHQco+lmgQsfbi6w8gCcrGE2XiK3Eaj88ZD1s1kQW+iUby1IuSjTM8AVoHEcr8JkcI5Ze
	9rC7rJ6SU2CkSCuBuN++cXjHQlmVQ1F2bwbfP2/EDKX15zIRNyfugLSmYayZu2vUCyT5GWL+Yd3
	xpSmDm509RCmmkrvtpD4aE71QYxaAsVfNYwceh3c6gVJAhUl1m4+y/WXxeNhOtNZhm0N24Gj/sv
	xvMxcaEvt5CqCjDGT3x8AAbx3w==
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr299151141cf.77.1796175044341;
        Tue, 01 Dec 2026 17:30:44 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm181779596d6.42.2026.12.01.17.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:30:43 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYZBD-00000002Dzt-0J13;
	Tue, 01 Dec 2026 21:30:43 -0400
Date: Tue, 1 Dec 2026 21:30:43 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Dave Airlie <airlied@gmail.com>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Alistair Popple <apopple@nvidia.com>,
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
Message-ID: <20261202013043.GC351887@ziepe.ca>
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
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
In-Reply-To: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>

On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:

> I think this is clearly where the divide is. I'm with Christian here,
> the exporter allocate the resource, then it owns the lifetime of the
> resource. In order for it to have complete ownership of the lifetime
> of the resource it needs the ability to remove the resource from other
> users (i.e. importers). If the exporter wasn't to free some pages, it
> should have all the information necessary to do so but traversing a
> list of places the object has been imported and a method to forcible
> unlink it from that side.

If you change iommu mappings without telling the driver you will
create data corruption as new mappings can fall to places the device
is still doing DMA.

The driver MUST be involved in any reclaim/move/revoke process and
DMABUF already has APIs for that. Managing this lifetime is one of the
main things it does.

I don't like this notion we can trust one side more than the other, it
isn't like the exporter drivers are amazing clean things either. There
is a reasonable level of nannying..

Importers are expected to unmap. I think we have to consider any one
that doesn't to be broken. You can't fix broken with more broken
things like force DMA unmapping and hoping that there is an iommu,
then hoping no corruption happens to crash the system.

> This directly conflicts with Jason's idea that I'm not giving
> exporters the importers iommu_domain. I think we have to break this
> deadlock to move forward.

I just saw someone in drivers/media do the most insane thing with the
new DMA API, unbelievable. No matter what we build someone will find a
creative way to abuse it.

We need to have a 3rd party "Switzerland" if you want to keep this
direction that limits the exposure of either side to the details.

> I think I'm still with Christian though. I think you need to export a
> "dma-buf" with a list of supported both platform and device specific
> types that it can be imported into.

This was the entire idea behind the mapping type series, it came out
of Intel asking for support for ualink.
 
> for dma-buf the import meta-data is the struct device, the output
> meta-data is a mapped sg for  that device.
> for PCI P2P, import meta-data might be just the PCI address of the
> importer, snooping, atomic access?, maybe we validate it can be
> reached, but then we return PCI BAR + offset/length lists.

No, the output is always a dma_addr_t, the dma api natively supports
P2P. You have to decorate it in a special flow to make it work.

Also nothing uses PCI BAR + offset/length. If you want to make that
you can in your own "Switzerland" <shrug> but it is an unnatural
interface in practice.

Even the P2P permitted placement selection shouldn't be open coded in
drivers, this is a bit tricky to do well and none of the DRM drivers
get there.

> for iommufd, import meta-data is the iommu_domain, the exporter maps,
> and hands back the correct table of addresses

FWIW it is a huge pita to make things work like this inside iommufd
and if it gets messed up then iommufd will explode in a bad way.
It is so much easier to feed through phys_addr_t since we already have
this infrastructure.

But if that end up being the only thing that we disagree on then fine,
but no giving it directly to any DRM drivers.

Jason
