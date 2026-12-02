Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175721;
	b=Kw8eg1SEzX6q9pAXNXdKXIfQVaqzHusdC69IyXd1PPJkly0nvUSQH05YpkusLzQFk7+x
	 OuEmPwzCDoTXJL0LiopZa3+JNvLHwFyZXdnMtvPDDHah9x41oX43IjAzlxZKd8Py8oOJ9
	 nGcFZdfJzZLEwg7mozEFhaxjsRKRDm0WEe7zaKH3D0vNjOtIOYvsaLJf0+KBRsRAz0AYA
	 +lqssj8yLNHLZbUJo00xcGkWZXLFq+hLGkHT9c4nf0F7KPBSI276Fj1RAP3UH8V4GFzth
	 NyNYvBsvoGYxIUHFo2gyo98s5LGm/6HipVOEM2YF15klKKsapXI7fWmEPWEjhep4NhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
	b=uevOSLi+pDW+gDNaJyiOvAL+hx99Gl5ZdeOkG7Ly6ycgrg+444HXuLG7u9h4hWFSEYFX
	 wpsnucZyWOVPo+Jg9JfaKuBUidN4bp8avth43rF9lbpyGBTA6tef8fwN2/gmASkmlcyVk
	 1wnBXeFqvDqXsF12vqnm6OiWdIDU4maJ5axfTv9Wb3ADhsB6BEafqQSY0SPC8LODz4TFM
	 W8NqNp/tdj85yVYJbDLx5Mlu730cLmuHEjeM+N29sKh6wtSbt2iKaZRZmBLSyIx/DnVV5
	 PLqyfWktoV6daMocKSzVWSVuXrDXUKsNyJyuEVjD8xUAEeqfylkYRJ4utQcRvwYLDxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTMmM2mU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF5D606A329
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 01:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF5D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTMmM2mU
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9211efaca89so70421426d6.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
        d=google.com; s=arc-20260327;
        b=e4YpBO410UAyLte026XZ/6rMM18W9btxod6AJzRgm69NUghwfC2Eat2Nm3BayA9T7e
         iO3xlCFjNdUnlrExNoU9Q3SiByDJprbxzhibixCRnKffDYKfH8nTeXli3c52xhVq7XkY
         YYb/rftaqMuiTS/auTw/zJX/1KOF2++U9leJnvVlTx+oaYLJKl7MfyTx1O1yUYx4pMLo
         /Nua2B9cWKfSltOids7VtABVci+8k/ubKdWX2hT6AoX6I9yWogFqpXxsOS1Q+Dt1cUeW
         T+OsRzbprNsTWrhR2uhgv8FSE+CMElfuNtpNQVnl/TSJCk/LssGXghqHuuIj+/IdyNRE
         RGtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        fh=kbulVOdqeFY1SGO9mzXZ3w5rj418amb9NRDZA1+K5ok=;
        b=CvBc6dneVrtvXQ10SjxcVbkxdzUZQebKeUZS1YFfvshOB0rBNKa6HAo4I442CqnaDd
         XyMa1z5YHxV4C6dQEiDXKdCDhiIwCK9x4Yjn7Xp+NiSM+WPAZV2wf7LDvILE3YxWXQ7u
         MrR0d81XBjVNGhe1V1/B800U4uky/N4yjRSAAbTZVdsNbjb/76fdAwWo7pZdRi0ecWTw
         QZuWFFqb9a5E+xGyvAobX8ZExvfB13gFP8o2eDtsGlDbWswuJUOpG+jFv6QKVHcpGocz
         WMSUfkFnbjxiVWJBXdhYTDqU77/0ocmdjKBOx+DGL+kOo659Rx8UWyuj1PgyviH2OH2d
         b/Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=mTMmM2mUnTy0cI4tvqXnPVIKpWlcRGVBqEwNfarEV12OpA79T+q6y2o+YAxQ3JmLw0
         os2TXva6zvWjdoKKzPjurDukNO/ISOQ4/vB5QNpwDCHvpMS/uN7iryr96C99K8nyS6jR
         yqbVjiq3aU9ndFDdSFZVWr3idcMK5lUi4VPQ3fg+pNa44cw/twIA0UvUSxR+JQhpAUeu
         Q/RNiWbWp3ErWv3wz26HKrV9GadIOwSMav7OV4LtnuJWV3gf5kVR6bfBAvxQFQrTuLc1
         mM7hTToc8rnTQRyhmnIVrlTqcFl9PCRDnRvmXA4uq1nAZVQ8/w4LDUuMJe/ASS1DxHAV
         e8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175720; x=1796780520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=UUH9NXQOFk3xK+s8OIdPhP3MpdpJ708kighzO7bWCg0wI/+WXS/jpgj5bYZCZVdziW
         qu7BkRTP/k0AMaUhDQpS4cZot0avZsQa6qePtU68yZbBFuRbrOTS2hlA7gr58SJRqQes
         O7w7TNkWGXPnRoDHu2oH+mnNbvorOX1+gh3WyXl56pYfUrmUqw18gPPVunsHd9TJlUR1
         C/PK7sqKmFHT+r1BtUKTuR8Oc6804E+nDQ6uic1ttXhkgCvZQ1PN4oM1RshFI33MOLmX
         EWyzMQXJ4kcSAi3TmSfXLQok48lzPOYyP21x24BNyTzdRqECcQjDe5e6o4O8ZzscfBTd
         YukQ==
X-Forwarded-Encrypted: i=1; AL+hErE1j2tj4jmXC9B5h9dhOv2GAjT4J6ayIE1J7ZrlT/I1hxiz9ivzZ+TdMOkzxXuoEiTiBUBoFCzR/Ttx@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ayn+n9P2pycsrqwzlWD/616TbPuJcuA9WGx+/aVq1DepQk8h3
	lfk4NDnTUKmIQVYfG2S8DIIJRNOHvXpov7amBa16TjH6O7UGhTO+xkrZIKpzR507/jbJRKH6KvK
	zix7TDjGZirNKiSJR1UNaNUfY87nhsag=
X-Gm-Gg: AZFdTZeH5HGwep1H0kTA8sKWmymYmTna7Xm8WbH4n6m8JWEQ9gt/Trz7oyT/Cm0Rj8G
	R0b28vPJKKgL275/Ri0HibtOA/Xlid339eQk735mj8oUSukVr8aoUrjH1Bpy+AKtIrLFIgvu2aw
	ggCutNdf6giCkZ+Eo+IEkzF5g1dITkHDt8yr+2kkWNjwLXdHYgmuiOsM9lVjJFCkeVvTBV7tdD8
	TYrMksgHuOgJ8BM2k1NW62wqP20aLycylzUUOGA82f0UOwH2yEmB6sE07QW6bJF3ZMA+I3HMt3O
	Y7ex4kfaZNIqgYFI/Nwrr05UIKGCh8UCT4KbE0fhNE0LJOlYf1EiwaGiGSB2UBrK7dhxGCUKc0h
	SjTtLnuQ/uGTpLU07OZ3wMxArJeTjk2DyrOsbGMrk/5QHzwpSx710wHmcfQBPMRtizpve/U3bUn
	iblAnLKkw9jV6BCT9SD0PtRQ==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com> <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.
