Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848243;
	b=0g8hniynqmDGG3FerJK3fDEub27R6fSPZtVkXjrfbZx9P6gM/5Ew9xBPtfQxUrGeJrFX
	 olX/5YvsLsIi/VrCVWDVmO7vAzBqEv5hQAjofQP2XsFtfXHgp0PJNhDu6XtwVCrVvd96S
	 4GJwotc57VTLcEuF1L0Qum9lz1NaQxwPwxhOev1oMuacgnScy+RmhZtmrrzQ0QrCmjVKc
	 RYD+6+USZVmZRl2gQJglDxGbjVFg6uu3U0HDfDCOhZBuovHjPreyujQ+nOWH+FxvSKrN8
	 kpD8flh/PGAyxFdyAdtbcKCZuf6lSBjDIhNN0mOP5+Pa8FjVH3ccKYHViPqpAazd4NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
	b=hFLQ5IRDxEPkZp2l8YmnMful2a3vAZ1oGDdgHBRjzgxKymmXCRJ6YfHtppGqaGf9EhdS
	 q6O3dRpQd1jc0UXzIGHIWcZe+IFLUndVuT7hjbMX5ZZoTD6XIC+1bmWB/k0nlF4HMJCES
	 +hZM5eKfx/RUGWWndQFfTlAdswv9NuYVuAWMhSThLFXrG+hbHhrmnTf6PUeJz+blOZs3A
	 tnU6XP9zsKVEmAP9ulvFkUaG6dYlunnth+nlDTQ3ASCJU/g5Aa5QVg1yWrHu8s0ZdZT+4
	 pELVvkgBJk/xxaXQ/COTiSO2QunMEOxLtmPwvLeDkK2b19OQWXKd8RAPMNwFRJf/ZnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfMtUO6d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9916606A334
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 10:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9916606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfMtUO6d
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681efff34e1so818725d50.3
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 02:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848242; cv=none;
        d=google.com; s=arc-20260327;
        b=g6hX2O1AIGdZ441pEVhcRGAvoW4ZvgxsSONcLM041zYcI7l1xY4npxJPSfwgPXx/Dz
         1qJim+fZgctiq2UP+KSGONFC1B4MNFcWmNV6SaVSGP/gKjVcAStyKd0CbsY/Xastgdcl
         PQZ72ve2ikbIQlbeZYreKIOJYKb6thx3umtie8i1j3ZM7Z2U03V2uOkEQEC5b7bRFX5b
         ob1dTauRXdKIQ/fnVNf1n6qLC8gMen1HRx8Q+NRyGI3aUp5SJ7VAfSnm8CpfkAO5t+4S
         OPWSdC6G9YENx+bKFEeiwTYwI5bjeStn4ZwY1rduyen9ByC7BEPBsv/MLX7RRzO51nTS
         7wDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        fh=NmxwXXBuua8WRMBAdKSkynhqItD0Rox3OWbZT+30V9I=;
        b=kvG2Qw1fMCHE3Z59j8kmvyYVONeXoOkVWV/mmBN5TQ1auB1fQFod1WF0twpKjM6rx4
         nBZW6p+mpEO339OOtQQc3vyg766jJDKjyplTwN2olx2Kz1/yRF5SX6oy99nfg0j9EAjk
         HY457iLJQAlCm5acnqQKSc2kUNkMVlGxeievrVt5/Q3w7d2b3RoLWWuiiF/PhK8qA6pQ
         +aL2Y/xlDkQ7baVAm339DYuAseRlhQ6sABhw7REq68kyqcOXd+/kCSwT4EXUWBq5LHV4
         35R7NoTYNV8+xkYYeRIzzr2vlOvs2GaRj5kQR56NJT7QQC5kPrfU6rvzQbdeSgLkNuOl
         QdUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848242; x=1798453042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        b=wfMtUO6dYDVAnuyOobcjGfUOS0nBMNNiuGYIr/P/1q1oTSgVcEK9/XEyHRKKKZW7bi
         +ckNIyv6DZgx8vnpAcd1kwqxWlr8yPJiwj5EjZcZIMZTbXNUi5plpTgMG+s8H2Zhfk9S
         dQB5PUA5BrbQNm2O5gSmFc7Q1/tKe6VmQ0mMtp/KbuNLaYGkwphuqT8vJ0RYoqCN/XIX
         hsGnWW3/oU/UjjwhGamYQ6QqomaJmJOnK0Sv1JhFb0AdA4NbHyJLlHL0aHdCgfp6QoJW
         LRbteCVG3O2KyGmae8tNHBuiwprqtOuprUzXBhSQqaTd/uXzL3NjjSQT9gH8CGU4HrVC
         7bnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848242; x=1798453042;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        b=NDgtIuVPgKRbrMv9RX+WJVAs8qEqsDlNg9mOD0b81B/933uV2jGgxPbmtjBUHkrawx
         C7aTkz+AY8Sowrj3sqaIFQ5aJlpknrKn3171rJDq9kGo7wniF5HBPmvliWK1mfXLBP7K
         BdSxud+SeAejblUIRxw2WmTEOnytUySxx/ASoJQXeXDbQfDAKVTnbcGDJTRp1poi85Bn
         89j1Gi7N/3dEj7cZClj/v54nVyqUuLvQ3YgdOPPSolfQGsZoJscsSDtdE7Y32feBGn/I
         Ul5pcFa+H7Zt6NIvP/2VlcwTrw3pLlaHFfJfhYlJ9ueNDZCpQRuDJhP6JJfcCMNXRf7X
         EkdA==
X-Forwarded-Encrypted: i=1; AL+hErHpDpRR/XbLgMcq/ymCguIxCBgbWGAKy/1Y4o6Vtq8YwJ28fUQ2e2lBXV8jrL1SZKlwYr5LdJub8nGS@vger.kernel.org
X-Gm-Message-State: AB4q+uEVm/ozrvnKZljVi+TEc3ETRzUicdkHvh432bHXP2bUsUleXr7k
	5+OspphGGF/ykDeZAhQ2n/e3UneukAGnImqPWmiA5BGiCQsiodKWAa/2wlYuo1yzYA2fKWW0jkH
	3wNALkpRYmEDtL9YOPN2DMgwI+wItqOs=
X-Gm-Gg: AZFdTZd4U33wg89fCEmozMmdqsgGbVw+NZfvejA9OIMFlbq8Yle2hcVNnapz1rI9DrN
	y5JrCwY5Y07ShmxUBOEuwsB11L0+0l2U3GeKNIkrSC4rkFEZXJufAl+cGGXTN9oOulPdfJFTrKN
	IkGkZWQjfSghoqKEwtQANUqgoQVX57F2Mqb/cfX3xQSbTG3cRmxlcdwLyrY47+N3ZArwIhL/ol5
	iOv9jRXJQ7JOwcB2TxfGcTkRuxJlVtQ4PfENdxrj8hUp+8fM/RODYVbhHlJXgmMf5W5HGaJQLPU
	3ONPKdUVdHy0nKu+7llFDLLv6MMA8zwPK4cn5g5Tffn1XCLIlhAbBAViOwJsZUkOZBMpXDWG76j
	Bw4cfWzdSnxWc8G6wi2VHJZ2OhMyXCnus9h7ehzlMMfkyF1RoV94CymV0
X-Received: by 2002:a05:690e:108e:20b0:681:d869:da0 with SMTP id
 956f58d0204a3-681d952331emr1476079d50.0.1797848241839; Mon, 21 Dec 2026
 02:17:21 -0800 (PST)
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
In-Reply-To: <20261221074926.GC15982@unreal>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 07:18:30 -0300
X-Gm-Features: Aa3M54rTFa9ecvxWSPAuA7GbNjz6cI-VbEmgxPQyqkqAESQowVghMtoRbq837dU
Message-ID: <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
To: leonro@nvidia.com
Cc: chengyou@linux.alibaba.com, kaishen@linux.alibaba.com, jgg@nvidia.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> The Linux kernel does not follow a defensive programming model. If a cond=
ition
> should never occur, add a WARN_ON() check or delete it.

One concern about using WARN_ON() here is that, with panic_on_warn
enabled, a potentially recoverable backend configuration error could
trigger a kernel panic.

Would it be preferable to retain the existing validation and simply
move it before the PCI resource reservation, as proposed in the patch?

Thanks,
David


On Mon, 21 Dec 2026 09:49:26 +0200, Leon Romanovsky <leonro@nvidia.com> wro=
te:
> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
> >
> >
> > =E5=9C=A8 12/21/26 3:55 AM, Leon Romanovsky =E5=86=99=E9=81=93:
> > > On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte =
wrote:
> > >> In erdma_probe_dev(), pci_request_selected_regions() is called befor=
e
> > >> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected_=
regions()
> > >> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the function=
 jumps to
> > >> err_ib_device_release, bypassing pci_release_selected_regions() and
> > >> leaking the requested PCI memory regions.
> > >>
> > >> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_r=
egions().
> > >>
> > >> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> > >> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > >> ---
> > >> Changes in v2:
> > >> - Add Fixes tag (suggested by Sashiko AI review).
> > >>
> > >> Found by static analysis; compile-tested only.
> > >>
> > >> drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
> > >> 1 file changed, 6 insertions(+), 3 deletions(-)
> > >>
> > >> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infi=
niband/hw/erdma/erdma_main.c
> > >> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> > >> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> > >> @@ -263,11 +263,14 @@
> > >> dev->pdev =3D pdev;
> > >>
> > >> bars =3D pci_select_bars(pdev, IORESOURCE_MEM);
> > >> + if (bars !=3D ERDMA_BAR_MASK) {
> > >
> > > I'm curious: what are we checking here? Is it possible to get a BAR t=
hat
> > > doesn't exist in the hardware? How can these BARs differ from
> > > ERDMA_BAR_MASK?
> > >
> >
> > Hi Leon,
> >
> > The erdma PCI function is implemented by software in our backend.
> > The check is defensive: it verifies that the exposed memory BAR layout
> > matches what the driver expects, in case the backend gets it wrong.
>
> The Linux kernel does not follow a defensive programming model. If a cond=
ition
> should never occur, add a WARN_ON() check or delete it.
>
> Thanks
>
> >
> > Thanks,
> > Cheng Xu
> >
> > > Thanks
> >
> >
