Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796750407;
	b=fqNXAInLB1BdgN6bBYUMe40kYnlTVvhcEaw6wOCkYo/MlhXFjS4GeXR8dM8gQVPW4Hn9
	 lOp7y5jpubtHlRq6eXH5l9OhD8KoOCsDrloUzcZRXjAiXSPqdaZRYujgLc+MMYJU/pZ7s
	 M5VVIwdArg7Cu47yg0dJviZzfOGxKTowWcPEYxMkxFCng6ftusZwSNiCgM1dP2GgzgzdB
	 +IGE4KvVikAGM9DE3TdHHrfhRtmFq6q9ByNR9c1Y2/1cYSis7WKYJ3JWNyk7ljvL0qbCL
	 8CONdabpGHB2Luh/DTWhfnd9pL4mVilaCLsGiDSK4DRYIOitKgMy4EdBq+bqqQDlZsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/1TtrCs=;
	b=qL/uoyBKKW7WRyoeYN3T91QFoLA3jCaVHmYjgJQi/SfKhO9pF8+WUKMWCyyeGanQTyAk
	 f5zaPpAnW3LU28wQZcPKniBEeMTVG3etuZBZzr401jAgfeeM6yW749ceVUqA8lJDiT0/v
	 eK1hu3tJ6/ihiFjFJkMPdMqV9LuRWInK3Juw8IRzOYBEqiKNG3vBalatGwDVu8J7nskRp
	 vMKs/5iRMu7qNRF7mGR5UhCYk3qUxonCG4K32XQOzqp/grG5605+g2XoVP1zI88fMgmDt
	 z6lC7Q4sdnR4oxkNOTTnq91EDHmDz4pcLiD5B5atDvDXcvjgDgyS+vIeBvZwr6rlflA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDE2606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 17:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjqVs3639776
	for <linux-rdma@vger.kernel.org>; Tue, 8 Dec 2026 09:20:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/
	1TtrCs=; b=Mm94Pd7ZVnTuVLyev1jS9z3JRZNsxYwYLdQS/Ze+a148daQUlz/kb
	CeddURwLPOJC5E6Fu3dpHhkb2llGZ2chWTqWOBioscryCQMF7TycentlGc/iQAU/
	T0f8nKR8lqqCnY2mOsVZ83zKueAR4H8KCx9Uf+C5VW5Of8ZFGvSg+puTYpof3kDM
	UEFdL0KsBP5I6s9gYzmhr1cIhHr6xAZAfuuDWSGXH1ry1z7Qif3EXvtXzBmW6u9s
	XHJgJEkNZ8zAYrMOyQgK5EDHnWwY3h8EhYXFjljHCr8Kjtp7tSX4fia7Dmvlcb63
	JbIF9K13ydjeIhm1KzDBXm//5DXCUwzXQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2v30s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 09:20:06 -0800 (PST)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86287b38a31so128123a34.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 09:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750405; cv=none;
        d=google.com; s=arc-20260327;
        b=mR6t8yzihEM90vs7pz/aFm3n9xb78d87Mgor3S5QKorVBzht05CK61FvlKr/9Z9JKk
         qDjA5F7xQbMFSm7L7iLyTLLG8rvCiBYwdgivfce0my5gVc8ibTfRG+O5tqbqS4jgNvkq
         zXR+1vRHyrY0NfIy5ZaFmoQsvoJedbr7D/FFL1ocz1tHSUAAqCBA/Q9bSkcBNGuMNIf/
         NM7JK55rhDy7yRbPXqso1PsErYnNVuAPVIjOcUb9/dFpIxOZMLS+wUx0Okxw0QvbpVRw
         pSZYhwlUnYl4dCZD4kp4h70SYTimgT9e0xbfWUQJ57hTv0eBa+RmqJ5CZoqrX5lmQWVn
         6waQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        fh=TKTzkuRTdTgfhX6/NtaNWTCsS+9jKk4DSyf+oQHkOtI=;
        b=CqXiojqX1tEMcIYN89bpCa4vp1dznuCIyC2Ad/g2XDRqyf/jz9u1TRtsbhdhF7E/H/
         5dDQw4NgP5m6+oKVuQoSI/mtKT3yDmTYglJaVIlDhP5oESSMEvJfUqcr5HdZ0THOaZ5K
         7Da3KRliaYyhfJZGuaWmTKo21rDFoig2y3/ov87QFNdZXmpMZDzooJeiQnK2p9UL6R+0
         qBnqUUpkeGo8FqTEnaqQ6jBs9Giyee0R+I9UerL82LWqHUHUSGvO7Qdqv8F4PoWU2KL9
         HASeAOBAsJvPcKdElTJYTyymzL1ZClVIMiA/EVMy6jJBpHwX/QU6KFi00b2HY/5j/386
         jJnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750405; x=1797355205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        b=ZSkB47Bph6GpFG5KQM1amum+ZOXxgruehkaJ6tEfTIKRnWN6LradM8t87KRLnojfLa
         mBLpBcCpBx2EDCgzRegJQeD06xJovfftMzZLeyyldQzeVnty4SsPTtcaFycyHV6gf+iG
         Pf+w7hKKL9TnzY+0im5lBBUG8WgVkmk2igwIbD/tY99/32z7918mCNd29SjKS2kMo2bk
         6+tarS7mtKAlU0dKsvOtW7StTQb1jfLdHKRYKpuwBSUn3vPg24PNd/O+W9HFaTTleslH
         zd920dtmLI5Ea/Q2N2IeJnCSuH2UPf8aqGbLsGIWKsgtJyeX2GfX5VcG2YbvSm3xlLvU
         LdBw==
X-Forwarded-Encrypted: i=1; AL+hErFC59kRvECNuYoXSzFGeQ7Jox+t7w1jhcrNR0xioudPcARvAgM2XwnydjwC3YzhIsU3Q1J75XknnAUK@vger.kernel.org
X-Gm-Message-State: APuU4Z8OzGx9GoC68hPuVmhuEC9Y/XpnVIYzgHccCKhDn/K3frX18hn/
	ewKI3RHJ15RZzgItNCEnwr9rGp8W9x93/S+QK47+c2m0X81agvZ1cSwdRVCdYgls1VDi+C5Bkef
	lwVMONZpmw3L8RPSmTrTViJ79EiycRCaPeUBGvojKtL7r9te/AFH+lL/uHtMsLj5k1di1yQBWah
	1AM4+xrHlefemiWqK+NjIdTgbU74ut5kawA0by
X-Gm-Gg: AZFdTZcNgpS92KknZGplk6wpccx6gQUr0mEBx+TNXcP7HPHbfzBmX68d6U1VYyaT1zd
	MVCWgLPMUJ1qez8VoMcDts1u+vLkO6sZS6D49fmm5DXkTdbD8YykpxE8BnnZV7aOi8Eu7XqUm5l
	uS8Km9AopdTRlLh9c9gDbbpSnpA8H63ZoIRznpy4jz1xS6YgXsqWuyymfzVO8=
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id 46e09a7af769-8643bed59a1mr52858a34.0.1796750405154;
        Tue, 08 Dec 2026 09:20:05 -0800 (PST)
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id
 46e09a7af769-8643bed59a1mr52828a34.0.1796750404581; Tue, 08 Dec 2026 09:20:04
 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260731211601.3033906-1-zhipingz@meta.com> <20260731211601.3033906-6-zhipingz@meta.com>
 <f4ff7ced-63b6-42e6-8e01-9f01d2e59843@huawei.com> <CAH3zFs24esHCGA=wPrkiH8oKQCv7SnOwcBbkMxrOEvOVtwstYg@mail.gmail.com>
 <20260924233058.GA163130@ziepe.ca> <CAH3zFs2rhg6-b-pVDps1V8LsM4Dn48t4J4LFVyKOZtT4axdY=Q@mail.gmail.com>
 <20260928172939.GK163130@ziepe.ca> <CAH3zFs1mCujYjB=5ywo+huAjPJZQoe9u7NM4evNRYr5_ZQbcXQ@mail.gmail.com>
 <20260930121349.GD3401365@unreal> <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
In-Reply-To: <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
From: Zhiping Zhang <zhipingz@meta.com>
Date: Tue, 8 Dec 2026 09:19:53 -0800
X-Gm-Features: Aa3M54oZ8y4UBkcvoqGkgChUA5yCQbOcJSG-d8UBIzGPQ6T4TwsCwtdU5NF5hrY
Message-ID: <CAH3zFs23ZR4_1DMkzZYDpdTgehG8JKNrPV2uNgBECR7yq=DhbA@mail.gmail.com>
Subject: Re: [PATCH v13 5/5] RDMA/mlx5: get tph for p2p access when
 registering dma-buf mr
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, fengchengwen <fengchengwen@huawei.com>,
        Michael Guralnik <michaelgur@nvidia.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian Konig <christian.koenig@amd.com>,
        Alex Williamson <alex@shazbot.org>,
        Bjorn Helgaas <bhelgaas@google.com>, kvm@vger.kernel.org,
        linux-rdma@vger.kernel.org, linux-pci@vger.kernel.org,
        dri-devel@lists.freedesktop.org, Alistair Popple <apopple@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b183c46 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=VabnemYjAAAA:8 a=9jRdOu3wAAAA:8
 a=Dtomo983SWIi2ZQXzWIA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
 a=gKebqoRLp9LExxC7YDUY:22 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX8EC/6dhgXiSo
 JkGxEnXObFGH5/TUDDCECzHhhB5GOrTI2fQaQCQZPAYVlxZTZijDQWt21O/Rx+a5BWvxo1GpYY3
 qZ3Tvxu3Yl90cXy2nPSOpyz2DIPPf8bvCKnk+sKKH1ziFrKqe6r6HWteSkp+oH+rNq5DmEQMCJ2
 /ov+OJ/p2IoyKri7aJGmBHVXsviJYvst3CvsGPVnFVRsM6dt46qKP2MLEQM2iwtlpqqbH5xDNbq
 z0SXMfWBDb4G5cQRwG5btIFAVW0yx91rxVcm9iuK4OLnJy7cu8dxx8tph6/noarMb9BgJGJC9at
 GwYe5U6uUEtiUcaUkmtxu75a+IKxSHu0SfOLcM4XxOuYUPvnYzw3ujX29GtqOVBVne2Dd1vKPdN
 DfDSwJKW8yq4zuh0Mu4fb7FPIdi3VQT9AINcb5d0UQA6q46O4DbWjKfifYF5/FCZtV5AeZfMb9f
 fO1k8477xvK4kc9/RLA==
X-Proofpoint-ORIG-GUID: KpBHJFtnOSe1Z8wlNUr7qCtPYiWL0SOD
X-Proofpoint-GUID: KpBHJFtnOSe1Z8wlNUr7qCtPYiWL0SOD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX+kqL7MHOFXcN
 PrMm+avJVC8qk4v2bNgmyR/JGSjopaNzyfyLr7SNee8SGfRvB1DJfTy58Twwe14GH8jfAfdx+Ht
 nYBbrZNcMLlsKNpiS1nQIHmyDCkySH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01

A quick update: I=E2=80=99ve implemented and locally tested a v14 prototype
that moves TPH selection to map time and checks the actual mapping=E2=80=99s
direct-P2P eligibility. I=E2=80=99m following Alistair=E2=80=99s latest RFC=
 before
finalizing the integration:
https://lore.kernel.org/dri-devel/20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0=
-b672717c7fc9@nvidia.com/

The mapping interface is still evolving, so I=E2=80=99m holding off posting
v14 until I can adapt and retest it.

Thanks,
Zhiping

On Mon, Oct 5, 2026 at 2:33=E2=80=AFPM Zhiping Zhang <zhipingz@meta.com> wr=
ote:
>
> Hi Leon,
>
> Sure, I'm happy to explain the TPH side. I see you've set the dma-buf
> patches aside for now, so I'll just put the requirement on record
> rather than ask for a particular API.
>
> On the mlx5 ODP path the mkey must exist before the first dma-buf
> mapping, and its ST index and PH are fixed at creation. It's the same
> ordering problem you have with ATS. At that point mlx5 needs the ST/PH
> tuple and an answer to Jason's question, whether its traffic to the
> buffer is routed directly (PCI_P2PDMA_MAP_BUS_ADDR) rather than
> through the host bridge. What mlx5 needs there is the answer, not the
> exporter's p2pdma_provider. Wherever the route gets computed is fine,
> as long as the result comes back for mlx5's own attachment.
>
> In my earlier reply to Jason I said a later attach doesn't change an
> existing importer's route. Christian pointed out in the patch 16
> thread that it can, because the exporter only commits the access path
> when the mapping is created. I was wrong there. The mlx5 patch
> re-queries the ST/PH under dmabuf->resv after each
> ib_umem_dmabuf_map_pages() and fails the fault if it changed; with
> vfio-pci the tuple only changes if the device owner sets a new one.
> The route check belongs in the same two places, which I think is close
> to what Thomas suggested.
>
> Alistair, adding you for visibility since you're picking up the
> mapping-type work after LPC. mlx5 TPH would be the second user of
> whatever lands there. I'm happy to help: I can implement the TPH side
> on top of it and test on a CX-8 and a peer endpoint behind a PCIe
> switch, including analyzer captures of the TLPs, or I can take on a
> piece of the work if that's useful.
>
> Thanks,
> Zhiping
>
> On Wed, Sep 30, 2026 at 5:13=E2=80=AFAM Leon Romanovsky <leon@kernel.org>=
 wrote:
> >
> > > >
> > On Mon, Sep 28, 2026 at 02:47:46PM -0700, Zhiping Zhang wrote:
> > > On Mon, Sep 28, 2026 at 10:30=E2=80=AFAM Jason Gunthorpe <jgg@ziepe.c=
a> wrote:
> > > >
> > > > >
> > > > On Thu, Sep 24, 2026 at 11:17:57PM -0700, Zhiping Zhang wrote:
> > > > > On Thu, Sep 24, 2026 at 4:31=E2=80=AFPM Jason Gunthorpe <jgg@ziep=
e.ca> wrote:
> > > > > >
> > > > > > >
> > > > > > On Wed, Sep 23, 2026 at 11:24:56PM -0700, Zhiping Zhang wrote:
> > > > > > > I don't think this belongs in the importer. Every in-tree dma=
-buf
> > > > > > > caller of pci_p2pdma_distance() is the exporter, in its .atta=
ch,
> > > > > > > clearing attach->peer2peer -- amdgpu_dma_buf.c, xe_dma_buf.c,
> > > > > > > habanalabs memory.c. There is no importer-side caller.
> > > > > >
> > > > > > Right, and they shouldn't be doing that, but it still has to be
> > > > > > checked that the st is going directly to the peer device not th=
e host
> > > > > > bridge. Not using the distance, but by the PCI_P2PDMA_MAP_BUS_A=
DDR
> > > > > > indication.
> > > > > >
> > > > > > I fear you will need some of Leon's series to make that happen.
> > > > > >
> > > > > > So probably the proposed change to dmabuf ops is far too simple.
> > > > > >
> > > > > > Jason
> > > > >
> > > > > Hi Jason,
> > > > >
> > > > > Thanks for the comments.
> > > > >
> > > > > Agreed -- the tag should not be handed out unless the routing is
> > > > > PCI_P2PDMA_MAP_BUS_ADDR. That can be enforced conservatively on 7=
.3
> > > > > with two changes. I can fold both into patch 4.
> > > > > ```
> > > > > In drivers/pci/p2pdma.c, make pci_p2pdma_map_type() callable from
> > > > > tristate VFIO_PCI_CORE:
> > > > >
> > > > >     EXPORT_SYMBOL_GPL(pci_p2pdma_map_type);
> > > >
> > > > No, that's been rejected several times already.
> > > >
> > > > > and in drivers/vfio/pci/vfio_pci_dmabuf.c,
> > > > > vfio_pci_dma_buf_get_pci_tph() gains:
> > > > >
> > > > >     struct dma_buf_attachment *attach;
> > > > >
> > > > >     if (list_empty(&dmabuf->attachments))
> > > > >         return -EOPNOTSUPP;
> > > > >
> > > > >     list_for_each_entry(attach, &dmabuf->attachments, node)
> > > > >         if (pci_p2pdma_map_type(priv->provider, attach->dev) !=3D
> > > > >             PCI_P2PDMA_MAP_BUS_ADDR)
> > > > >                 return -EOPNOTSUPP;
> > > > > ```
> > > >
> > > > Also no, this has to be done via PCI_P2PDMA_MAP_BUS_ADDR which also
> > > > enforces putting the determination in the right place in the code
> > > > flow..
> > > >
> > > > > Two properties are worth stating explicitly:
> > > >
> > > > Ah! AI!
> > > >
> > > > Jason
> > >
> > > Thanks Jason, I see what you meant by Leon's series now:
> > >   https://lore.kernel.org/all/20260928-fix-p2p-acs-v4-0-v8-0-404453b9=
c435@nvidia.com/
> > >
> > > Looking at v8, it seems patches 1-4 can stay functionally unchanged,
> > > while patch 5 uses dma_buf_p2pdma_map_type() on its own attachment for
> > > both the initial TPH query and revalidation. Is that what you expect?
> > >
> > > If so, would you prefer that I wait for Leon's series and rebase the
> > > whole stack on it, or split the series so patches 1-4 can land first
> > > and patch 5 follows after Leon's series?
> >
> > I would like you to join me there and explain to Christian why the
> > importer needs access to the exporter's internals.
> >
> > You are already second user for the same functionally.
> >
> > Thanks
> >
> > >
> > > Thanks,
> > > Zhiping
