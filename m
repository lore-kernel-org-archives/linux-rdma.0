Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851625;
	b=E9uO/83w7WyHuWjxgDuopau5bhX/XiE+u5Xb4lNMQzpNriRBqkI1SAUEmArZyEFpeJgy
	 uHh3TtP4zULfW4fd+VoOB1OY2CUFiPGJVoiXLT5yTyePzrXk4kKWQr2CB0vHO6f15tM6A
	 YgYJk0OQMAqdxDhbElus1i8wR92hEh/9y96zngk/+RsMWCilvmMzKfenlNTQ+FriPNLwC
	 XzH2kRwP92na9jKkMPEqzxO8dENPC1Otwspuel2HumRopIHh6Q6MNTqFCGkYE3sdZu4x1
	 eyvqkVZTKyf97T//X4VDJl09P30EIxBgnSuWsgDkjF8ozUwALCdp6Y9km1lfOBOcTGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
	b=KNcLSNQkIULS5d8z0gd2wBBo5ugW2WaVPLSwGDb956zkX/+LMYOf472dZXuBxlCUuwar
	 0MPI4pJez5jzvA41WqudAFLHSD/wosUK96Zf1eyxtk9FLDgJ4D8sWJC0F3j194yfHfplF
	 3ZaJYybxDUWGSTS8W3nyIB98IRh/6WRp+VramEfu8gv3qbjuRlCy+jk7UwyhIia/XmC/r
	 rqoUdrxygJ6v3xK4m10eZ2eruiIr+RuGzBron5rtv0DVIVKnI+H4Ts3uj9e0S5r0Nhr0C
	 8nE+f9P0HNzCHWa5/malvDLVyG5ctdieu7jp542cGI9cjq2eVMnHGyu4rrol5Uw4GeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xF0X/tHu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A313606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 11:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A313606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF0X/tHu
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db763cec7so3307251d50.1
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 03:13:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851624; cv=none;
        d=google.com; s=arc-20260327;
        b=O4FvdQ43CkU8olgIAy07WYBJ/r/FhEGkCWWcr35/1mdq9w7IuLomgpGUFxCrGDSViX
         71tS+kuG97eILSf5boa4dbh6eqUQxDhNAlVUecQLFFHMCN05Bi626aDPa+RAroUEuCoW
         rTYg+V2/roeE2A7/1NyIUoZz4q0hSL1GM4fhGviGTSVZQ5oK2M0BJIxslhwSsTOeCtmG
         RMfPX8SK68W/kQfgrmERiXOSvdCFtYwDGLm6Ag028rGKnSS9NOffIe1mWL1zUD4YTygM
         eIXl/zcofIFOdrk9yiPWlqyTuy1hZiX6AAOWKQYMGcZHECSTTSs5PJWlMFr36zzH1nUa
         7M3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        fh=gK1aJLOaw5UgS4P9KuB49E9S7z5hb/Nfg1mVG9wMgj0=;
        b=YUDVcjA4mj43wukgHM3ZIMzWesi56wYbqU7XJbEDkwULyulxGauopFuN5D51NzM50m
         JReGcg1oi1sMIqS59u7CS6uDh5GANzrZvKzfyE5Dc9jV3ijmcUrlf5xQUy8OfhDgi0SS
         FbTXFD2J12yn3l4KF6ortoWjyzcwpr66Mwfj5/SxFB+bW7NNgo8ea1/ZlqHshiBoOox9
         kkX4hnEqp26fbRedY236auHYVh69wpNPerrRCfoWvZGBWrY2J9GcxxrPJOizvJYudHZ+
         wx4QInxQAwVPoxI1qtZ8YqupmOdLKnbD9MaQF3bE9W9cwLqJ69jnCwtEvv9RoXYP3wd9
         BZ8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851624; x=1798456424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        b=xF0X/tHuZ2Esc9zgdp/p+pxekApZUXnhsytckFl0psmaacSCwZi6lBGtd7JzwpBBsA
         E52EViK1DM3LO4bZ73Wv4vh1hxM8ZZIZEdC7+qgAtw4uaet0aV7val/13zuaKboy8oy1
         FmsSPmRXsKrL1sSXFHdiPUhECiOTrWWkSrIyagPqYiFP7Qs8dc4ke2ZGTRBzyFWHQ0MW
         k7u16jC1qRdWCCiYEvxN/9CLe00UToi8UV5xe8esJFW78LcaJzB/AK08bVB2r7Lo5K86
         P30GEz52Y1YkorLgYjpc10ENsU0uQQ9/VbYrHKruYHKc6XSiiST5mJdDFU1gez+MDn8H
         Vvvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851624; x=1798456424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BsNLxgS9L2EiA2GbyJDU8DaTpPKBSvBDKseGTZjOl2s=;
        b=x9v23/zQCl3mUltkVBaw5zf38sX/1dnkqmYjPhnaxnHbyZyojqpQ5l8BthAGGQk7Sf
         ylpcDLUCZ0v1X8J2gNA999MitEauLMMImpRtAaDoHb2dK4iqBZJrRS9HkJjlxe0F7fCa
         BGAys4b7RD4xgTJvNNv2hmS44ViEHnKC1FOu2yqEBaiEst7Ai+4F19KopIm7lI6qc8Ey
         A3RSR2ETJKBU10SaUruY8KyO4CgYo4MYXNb87RFg/7Y66s9MDQgdnGw2+C/swxnG0fy0
         931FfRxwHMovUbusLqXh05Z6ENGOiVX3UWN/CxKw8kx/nLFc9boaTS3u4/WB5ZOkR8mB
         vUVQ==
X-Forwarded-Encrypted: i=1; AL+hErGpepj1fmDiKhfRu5QZL43drsk0hX5G+3Wx5BiNycSkB9HmcmXIMdQ8CbJOnRzbplxy+sWgct14tMvZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGL/bxGpOquqgOAE3/zthdaAVpz+Zmeua6f85YxWn3oPaBH1cJd
	2MijDOQ5EkmnijpMBEwXW3wuUMbvxWQLPIzUkUsfqK8Lr6A1ilFVjif0SHc4SiViv0v9wIZvV2T
	8tqskwXRjFpLVflSVG7m6EngeV8E6HOg=
X-Gm-Gg: AZFdTZfLn/pCyo0kOnHxc6Y3xKU7usQ91pua/hoSx7VJLvjZSD87cJFcuckRm9tVlYU
	nL5Aw1UsMPOIHy446i0i1mlUCyqcp62z7Rcd/4OrIgZbOz7j3YhEsolCsaJdiuMuLSIo9IlF/Mt
	gryPnSTmpfgWHs9qp/ncpCk0SBA4pEOvlhXopStYnKOmxULmcEigczhqBjpmdUZlhok4kVkYwTl
	JMd6Wr/vu7HeCkB/1B4BPJffjp8/6iFkfK0JxkoeanQ2cudWdqDZ4wHj7yv0XdxSQ4sOwZ9qjN9
	qvl8Mprv6Ebjpz3z0rZKbxK/RZ/TaO3GiPazPg+jwrlmUH+NgQvCkp/5hqTsQ+/eDm56ymkMyNF
	1bUS5ZRDgIOXEbyoF3+4m1b8Y3Tv3U9VKFzWYfnceMBGl15DSfkfOQe2Z
X-Received: by 2002:a05:690e:1917:b0:681:efa8:ff4 with SMTP id
 956f58d0204a3-681efa81251mr1055821d50.91.1797851624371; Mon, 21 Dec 2026
 03:13:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220122132.4030-1-davemadmaxxx@gmail.com> <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com> <20261221074926.GC15982@unreal>
 <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com> <ed6c76c5-3b68-411e-9f90-d686e9f09358@linux.alibaba.com>
In-Reply-To: <ed6c76c5-3b68-411e-9f90-d686e9f09358@linux.alibaba.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 08:14:52 -0300
X-Gm-Features: Aa3M54rnEShmVblMzuF4-YOWvPvkUR6DntzmVsED2CIfR9OolI8huFiKf9GEkK0
Message-ID: <CADy8qZhJcKzm5SmK4w_tX2OaUevH2o0pJQpbBq8uykYWXC5kZw@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
To: Cheng Xu <chengyou@linux.alibaba.com>, Leon Romanovsky <leonro@nvidia.com>
Cc: kaishen@linux.alibaba.com, jgg@nvidia.com, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cheng,

Thank you for the clarification and for taking care of the fix. I
understand the approach of removing the check and requesting only the
required BARs.

I appreciate your time and Leon's in reviewing this.

Best regards,
David Maximiliano Hermitte


On Mon, 21 Dec 2026 18:51:32 +0800, Cheng Xu <chengyou@linux.alibaba.com> w=
rote:
> =E5=9C=A8 12/21/26 6:18 PM, dave mad maxXx =E5=86=99=E9=81=93:
> >> The Linux kernel does not follow a defensive programming model. If a c=
ondition
> >> should never occur, add a WARN_ON() check or delete it.
> >
> > One concern about using WARN_ON() here is that, with panic_on_warn
> > enabled, a potentially recoverable backend configuration error could
> > trigger a kernel panic.
> >
> > Would it be preferable to retain the existing validation and simply
> > move it before the PCI resource reservation, as proposed in the patch?
> >
>
> Hi David,
>
> Thank you for spotting the resource leak. Following Leon's suggestion,
> I will send a patch to remove the check and limit the requested regions
> to the BARs used by the driver.
>
> Thanks,
> Cheng Xu
>
> > Thanks,
> > David
> >
> >
> > On Mon, 21 Dec 2026 09:49:26 +0200, Leon Romanovsky <leonro@nvidia.com>=
 wrote:
> >> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
> >>>
> >>>
> >>> =E5=9C=A8 12/21/26 3:55 AM, Leon Romanovsky =E5=86=99=E9=81=93:
> >>>> On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte=
 wrote:
> >>>>> In erdma_probe_dev(), pci_request_selected_regions() is called befo=
re
> >>>>> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected=
_regions()
> >>>>> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the functio=
n jumps to
> >>>>> err_ib_device_release, bypassing pci_release_selected_regions() and
> >>>>> leaking the requested PCI memory regions.
> >>>>>
> >>>>> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_=
regions().
> >>>>>
> >>>>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> >>>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> >>>>> ---
> >>>>> Changes in v2:
> >>>>> - Add Fixes tag (suggested by Sashiko AI review).
> >>>>>
> >>>>> Found by static analysis; compile-tested only.
> >>>>>
> >>>>> drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
> >>>>> 1 file changed, 6 insertions(+), 3 deletions(-)
> >>>>>
> >>>>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/inf=
iniband/hw/erdma/erdma_main.c
> >>>>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> >>>>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> >>>>> @@ -263,11 +263,14 @@
> >>>>> dev->pdev =3D pdev;
> >>>>>
> >>>>> bars =3D pci_select_bars(pdev, IORESOURCE_MEM);
> >>>>> + if (bars !=3D ERDMA_BAR_MASK) {
> >>>>
> >>>> I'm curious: what are we checking here? Is it possible to get a BAR =
that
> >>>> doesn't exist in the hardware? How can these BARs differ from
> >>>> ERDMA_BAR_MASK?
> >>>>
> >>>
> >>> Hi Leon,
> >>>
> >>> The erdma PCI function is implemented by software in our backend.
> >>> The check is defensive: it verifies that the exposed memory BAR layou=
t
> >>> matches what the driver expects, in case the backend gets it wrong.
> >>
> >> The Linux kernel does not follow a defensive programming model. If a c=
ondition
> >> should never occur, add a WARN_ON() check or delete it.
> >>
> >> Thanks
> >>
> >>>
> >>> Thanks,
> >>> Cheng Xu
> >>>
> >>>> Thanks
> >>>
> >>>
