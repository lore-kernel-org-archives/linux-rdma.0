Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358335;
	b=R+TFc8Q8DAsYvgVGqKMIex7kfUjdFuddtEj1w9vdlx+83ouftWw/3DNwPvUsEI4VrLVr
	 +fYRveLY9UupkKzau75tptALVdagcNyDOPLdmrDWmPK88c98FQqdfMpUywfmccnDDLE/o
	 G0+ScCC8laoCG6Kc4k9HfNeANeB+Zs263FsQC57Iu7Zgf7qALhJpu6vPxIHCBx023eay7
	 1bu/35oLJPMM0YngZFNRaJhvBpqxmSQZOHXvNQDwRWbS/iw7PTqCzgE4gX/qjm0cxXvFa
	 BouMV2HJ6vVyoin+2BGCThqQE+vtsV9BeNJEASZqjY0Bf51+UZXFKMgJOzTBt17MCDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
	b=yamvnpzv7jaJJKPbuNpdAKnljtrjxyfSoCHVb5TbSFMdb+lSKt/juZkZA7iIZVtU/Z66
	 JzhcmWsc6Q3j1QeQEunKrfm5qCYdZsHWd889c+p0mYAVnONA2kSTHRKDlsXUrVtylHcUh
	 2spV1ocQKjssE/ZwyCDC5Smsq1e6YTxkRdCSLs2nK9MYIky8Cbh5yqXwHTq2ze5z2SDlU
	 rML96Js5f67rHo9siBUdqCTomzR8cWx1aSB//1FVT21CPx5S4V3PxCNMe8szErsPoz7x8
	 0EQpJyN1CoNCeJOa5krmtRWJ9qUcNDw/KIbHYOmZzL1ZD4X2uVbqMkkP6G/6fPggjeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="a001/8Vx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419A8606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=a001/8Vx
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0230648f1so433898e0c.2
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 10:12:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358333; cv=none;
        d=google.com; s=arc-20260327;
        b=FzjIPZZTHTYPFPy1VqWt5nI9kmYoHXBt+uZASdeikjfdngYBF8uDJH8y/ET96GW0mV
         fXgoryonYuERq6jkQ7hRwQ/oi7CczMFqTyGEzST3TygaBTKN5pRLxJ/ycD487+WA2nal
         phyeCl1x8TmsLBwQ/QG48+8C8IxJG5lMjJDswcgy8ddH3UrrSpGW4pU43qtB+srrjE78
         xhDTCkNghrUmNlcrctsH7CVXnboR0dLDmXiR+sGASl9l0QhM2+6NPtOpDhtsDQue1GvM
         3eaz9CvIOd1mOkzTQ+qCkc7ZQuOXertX073Iovk4vZnYUg+BWtzP5yyIgKpJP2hEa/6F
         UnGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        fh=JwdEONe62c4KDTP/ACxoZTrgJmQnI3B1+FZJBA6wH2g=;
        b=ivj+4EnZbmxyMS5Uz9Xh/nLBX0t4cH4s0DYCAfsTlwYAnVrhHiVDizEGklC5VFoAYP
         ZsTZubR6Ykujb6EnzfXejFGkAvYRZBIgTxpohS65BpKVwjW924ta3Ue9KPciryZvMY+N
         hIpmPk+vt0W91IaW0KBss59zBcVRo3UMRHXw25E4qH5UvTZdiIvKr25iprWlh8OIuDFN
         p2DQnwBxbUAlcHtLfzNor+lCymerbitlcWaQRUGZRgpZMad6yAT69SwOnHxNvIMS4yoW
         1wyt5OBGhDUewmmwNGX091lR+Xi0MmQ3SDeeVdhFV9x8jMX4lfejIjQUqDjLgswn+bjU
         N3VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797358333; x=1797963133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        b=a001/8Vx0JhCz6O/xxhM4DJVDeUq8tLCq8wF6KCE1kucqmhh/66gRwdJXwYlmSj5Ul
         tgLtvbT0P7K40O8wGgrp3SAMdfBHDWwmBsz29svlWQ3bKLHGI7dnU5wczrMyk6np3vfN
         45ZUCXl3Q8It+OESkSzbWlVXaEJfUJ+D4lE2aZblZYtHUtJg4Zch3LbKajM2/hDwhzx9
         vm3d1lyUhCdhWOHNv/8thc4HbGGaZ61TDIcMpqXH2kwmlixV48fJQlEH6Ft0pQtUG9ft
         oPm1o9N2rdZMTdfJSyXtO7isl5g1+M3GN9Zm9tTiGdAkAI734XK3AzXnE8hORYDzhje2
         zsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358333; x=1797963133;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        b=MY/VtV/PFkTxIIN8VTSQiVrxGHlmy78oiceG05KHBxcZEZBKXym72DGSYP+ZaIew7R
         KmYc+8iMnoXkD6EhdRMpZFL4C8PEFNM5XfrJhx+ZaUoaE6emPwf7X+R1IsbXcGb+Qxyx
         llWKeAlx1fd/L79QB2mxeWNYBDeDjOFLLQb2XBPHa2Kg3r6HoyB6koXbp0vE5T4kUpYy
         5e/r3FpA9Oi2edfGg9GH5tPLi3DxmwaE+8z+VHPBV4xA0JlqfYD05L3rrGGwUfQAjxed
         ocScPcJcoreGs4MO0GzDVUsMpls6HCUfE359tVVGFFeXFOFn3qqtqooE9oOubt0VMQCo
         xMiQ==
X-Forwarded-Encrypted: i=1; AL+hErH0CzedWV9AhNzhFgAYCWxiNsUatJJRjsFFjnqkMg0w06Nw8NKSSkCdlC0YC+R6meOqyHh8XInnXES4@vger.kernel.org
X-Gm-Message-State: AB4q+uHd939BVYA16MUmSPvhLGb7qIJq9RltTWt9cFlLqQLNOpV7di/r
	3Z9XyOGXoClCHMxMg7mRPEtdpEpFpWmKIpjUMZfdYV5uj6GKZGADCkr3ZeUGizqxyJyvlVmtlXF
	F7z0IIFnK61wrl/kAc+XxX9m7QxOQcGtB+ckcRzFO8Q==
X-Gm-Gg: AZFdTZetGMqjxqu7F7wq7XGCHVtHVbiQ8WeVY4DKZn3wFsrg12v+opZvxVTsMuXlPUQ
	yS/SdhQvGpvhQSxpBxRzyNhU2gGXbcoKGmmR2lWnExWTLrgUfnHoNn4kPgFZx/iQU8/GKzJ38TM
	NfhJSRAOrtDCbHb/yp8ASXAj0h3UHFaeORmbqrOT6EWWkDS5mREk6LUUVtT9yVTtIUPusi33dsx
	qGjpLBYYCvuHQqIY8caNTfvI9cM0EMlPDD4k0hiP+njsyKP+aqbptxXr2uMhMQ8UaZ+7quUAGxb
	UIBnPDAzqq/GTy1BmGy1La1pZMvBSQhpWlJyqOT3gQ+a+8D4aW6UHaz/EIuDHovgv4BqY+J7bft
	Zh+RCnQznIm+GeXSBGGEkJv4S6ZVr0lwhnShx+dlBcDqtYhXwyyctR6Zz/gEDHgbrL0dYK0X/V0
	e+73E8o+AvJcMedQobKZbam5r6goGZa0CXIvLsqbUp6DpSJL9vC6nY9ivnE5OTO4CJPz0r14Kln
	C6og5IoxvfJiQP0XJNpruEyQh74sXT0P8JBOgPIbHh3vBoUb5xv2MUI/7fPQhCcu2Q=
X-Received: by 2002:a05:6122:338c:b0:5f0:4b0b:d822 with SMTP id
 71dfb90a1353d-5f1ab57323bmr396992e0c.4.1797358333016; Tue, 15 Dec 2026
 10:12:13 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091312.2494124-1-tariqt@nvidia.com> <179730360765.3819725.17417643639662401715.git-patchwork-notify@kernel.org>
In-Reply-To: <179730360765.3819725.17417643639662401715.git-patchwork-notify@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Tue, 15 Dec 2026 10:12:02 -0800
X-Gm-Features: Aa3M54p8G0SxsrddO_SB44oOv64kE-EKdUYA-24NI82UlGcItens3FAreFOIScY
Message-ID: <CAKaoeS3Wze-U7p-6GOS_0Q7_ZMYvXbbg3Xk=NiY5D=o09xRk=g@mail.gmail.com>
Subject: Re: [PATCH net V2] net/mlx5e: Drain old TX SQs before activating new channels
To: patchwork-bot+netdevbpf@kernel.org
Cc: Tariq Toukan <tariqt@nvidia.com>, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, 
	dtatulea@nvidia.com, gal@nvidia.com, jacob.e.keller@intel.com, 
	leon@kernel.org, linux-rdma@vger.kernel.org, lirongqing@baidu.com, 
	mbloch@nvidia.com, richardcochran@gmail.com, saeedm@nvidia.com, 
	horms@kernel.org, vadim.fedorenko@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:00=E2=80=AFPM <patchwork-bot+netdevbpf@kernel.org=
> wrote:
>
> Hello:
>
> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Thu, 10 Dec 2026 11:13:12 +0200 you wrote:
> > On devices with tis_tir_td_order, the old channels are closed only
> > after the new ones are activated. A flow's WQEs still pending on an old
> > SQ can then execute after its newer ones on a new SQ, reordering its
> > packets and corrupting kTLS TX records.
> >
> > Drain the old TX SQs before activating the new channels. On timeout,
> > close the old channels first, as before the deferred closure.
> >
> > [...]
>
> Here is the summary with links:
>   - [net,V2] net/mlx5e: Drain old TX SQs before activating new channels
>     https://git.kernel.org/netdev/net-next/c/26db42b8baeb
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html
>
>

Hi Tariq,

Thanks for V2, and for covering the PTP SQs.

It seems only this patch was applied, but TLS 1.3 TX rekey also needs
the remaining patches from the V1 RFC [1]:

  1/7 net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
  2/7 net/mlx5e: kTLS, Resync TX fully after its WQEs were lost
  3/7 net/mlx5e: kTLS, Post TX context params only for skbs that use them
  5/7 net: tls: keep the TX queue of a device-offloaded socket stable
  6/7 net/mlx5e: kTLS, Keep the TX queue of an offloaded socket stable
  7/7 net/mlx5e: kTLS, Keep a TX connection on one SQ at a time

Do you plan to send V2 of these? For 7/7, the selection-time ownership
fix from my reply to it is still needed.

Thanks,
Rishikesh

[1] https://lore.kernel.org/netdev/20261109114734.2087878-1-tariqt@nvidia.c=
om/
