Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796097955;
	b=XG5qOeZdB2NTtaW9FttMQ0qspzawzz4VTqrtySrTJWitXeWlleG5Tmw5nzqtGQs40sKO
	 oUZObWGIDQDDvQmjyA+UqAi5wQXzbaW1BQ0D9vvJlaU8X7Fi9WoJpJpiEZvX0fewvonHE
	 3Kp6a9CcOF2NbR2XbiP0LdC9rjF6JWlR/JskcIri7PBw3WVpEyHKZoaH9uTJXXP2QokuY
	 0m0SPJXmrVn5pY4/csmxWBnxH1OW4QXuGSDNH+APHCx1hfjOyiXr7BHK/HvsbN+9hS4wR
	 c/xc/Ft6/PGQTzGkZu6Vi8oi0ip9BTTuqWAqgUJZ/sKHq1VT9l4x4VWiwDSNK2X8H1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
	b=3Hg41BtPVPGnXsH/UcSXJamJQtHI8Y9pcc7uyE8iw+Q5JDqxJbNHCvlXSWtJd7ahr/j3
	 0P0QuNbM/F39EATfZH8bWertp4DcSzn2BPlq/9zk0xegJ6usaleMz/JbDuEM7Eb9nKc/Q
	 Qfue6aGL7xP/x/9AmdeanNHq0hv0mFswtOx1uqwYzFrVgvYFiZzkXI7yIGytBHRhkfG09
	 iOLjgzYMnfzkFQ08RVEO0E3bd/ra8UbU+ZGYZthKBlbtm3//BtkqpHtBNpkxvwp+iJEEP
	 nDhQYdDXupRsi8YYLJZS0t2p4ltBw97NUr/vXQYbmikVi34n+6V4eCiwlKKCeWOSucQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E6E606A329
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E6E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5495d549924so118199611cf.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=jjeZblYopPXxrhnC0/6SfIXV5H/smEHAWlGZ8e4BWJQwqAHAquqpXuoC3qIOTPgdyc
         VaIPU8ns5q8PgoI4yM3nN3EWZUq+NClBh8fneP3L+zVsD8E9lw9qmjadl0sZKiA70xOk
         H0W0diOAbZqJmq1wpC3gZosPu6fz7nqnQz05WUC/z6sy12lJLpQGGPHg+LLjBN/C3z7y
         y5BML6lNitVQBJUkHZgXl+t5mG6qYJ4myr0fmM0oSeaqMZPDjKRU+rXeYKWzslmjtuGa
         Ux/wJ02foGzTy5F5nidLraoa518ZxDD0k8FOeyN6UpWJArUL8zzQgqBitZp/RwUKIo2a
         AQbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=MUJjDg6bFv8uN0Ok8YNu4yu0WMnT1L47v7pAy2GEofI=;
        b=BBVvu9HjtYidkUwtz+PGCR6dyfjfQ6R9msgG/1jPT4orgC6Hxiw+mQE3qEFV9KA5qD
         4DvGYB8ZUJSyjUhWKSWXboD67QRUA88nZX4OVHa2+yhY2ykd/aVxnHnYpSPT2Tgq0Fri
         Ito5DRLu6Vy5vpI/duJx9zXWEunIf/a10am/NU3S0qI+NvLutMZCClE8HaQkJb+6KWqD
         kSttEn/xtSwEUJuzwmdV5kuKecQYVwJpdcJgwwZietOSKflutrqVQgzZj2SwxXXKikX2
         LPiCJvoQQBNxQiZLg5LFPMMlhWv6+/5nOYSXd4BXIlndi5VK+8nrhPv5njypijpc8sKH
         iaaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=moIeUUMi8J1+INo1ci0FZG8LJhDS70mxviSvprxOEhV5uZF0FkzlSgKSewICzQGCRd
         VVj+oBVO11eFFtW+GubJcrpjPXUir7JAyK6EWU07amfuG/MSvuOCJBmzuoDTKErfcz//
         Ox6v0gSJ+pVesUaS6nFt5o06+EXYu8y1DB0CncyEcTCs00wBN0nZ9lEo17x3OepHqteB
         gJtVNiLojUHDiWdVVFLkT+Lfm8yWavNvPwSTZeehSmzzmITrhdm94D0DAGQrM6kQ4LxF
         r9B4zYoSyeDJSpjKXfwSCXmSeXdv5z1mhwMrCGBUCj2oufZGXe/q5fcfQiQGz1jlo/Do
         FqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=L2eop4JY9vsMdjkTpPMIJbuxPgD6ZqfUBLF4V1njenCWNSEedtruFXDzS75amHfaTY
         vPFHSP4LXUMnEVneuXNj4Todl/Ua2IpXvlETXzpX8HkaeqDjChy/a3U0H//+X4BCP/Iq
         nG+mM7P2/drGMiKp4kSzrIC4wRxsyfyG4fm9PmHHB38BnUUOOqQpjxy0b9kYauSePJPa
         eK3tNMv9XOE4njtmKLvHgenvWakWaY9KDwj+iueiDgO2R6OBjb2iMf2Put6WekMBlabB
         tXq/pxu1HcnM6MI1me0Z7/ofVoK6PH2x06x4VeVdECwzMojBoOs/uiX65YFyyVp2roE2
         Y4oA==
X-Forwarded-Encrypted: i=1; AL+hErGMEYkU0NMh9XqnNmfKzifaxnh28486zmZJmKjLhzspjT9rJddurakaqdGkaD7Tky4xUmL8Q1wcC5te@vger.kernel.org
X-Gm-Message-State: APuU4Z9SBBN+PDmk5Qy84iPU+1genQHkf0hnllnIBkwFbHq+F2inSUZ2
	yLy9jr7+ZQyPF08LHu3JjVpBBArWANgZGsjtqRvjD3nhDYZRwKGjYb8m3gc6ReG/BUKdDLpNjVb
	lm3S5DYQhaUVp8jBUioNQHsMGHd7fxXk=
X-Gm-Gg: AZFdTZdgTWnPjrG0zbUbYI5lUjlXo+RZ0Z5u5KXbA4Dt7iYfHynFFAxDxUpoM9tK+px
	89e/ctDzMKr7PjIXTHMYHoYapVNDX0P94b5BCTwLiRKwImmaMzLaTwSf+LhQO/2z+LE+BICneQ0
	Fj8nvZLg8KbmkMIwbCoJ4YahBohzHtnk4jop+z/DhB4yhbo/SYWlRGWvxs5GGmcPSNoSxqOL/ar
	5DEnrh2F46/mnOfchelC+IirkYmcKEx2L1nm3iL13JFuYUu0eGZetS2RaLSTAUnippjuWLlASOB
	wrRhFHrLWsV9Dw2oA6JwP5gHkfuG3klXesURd3XueYLvPpcHy2zyj7twr9jZ8IEORx0hgDTHqGg
	S5SkLNGTiihjblYB2kguldkWyP0uBYOG+qRdpLtWrzKVLltnaSzL1P51ALHAy1Ly3J/Oi2Zj6gV
	+bQ7XpBPnBsN8affPG4b8XsoDdAF7+XvBm51y76zpb4dI=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
