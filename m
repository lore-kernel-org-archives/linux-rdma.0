Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192533;
	b=O17rckjHoMCcoBuVT46aU5jzjhJ+aduJiWoUkiT0LAhfMBgfH6u0EhFW9ipHA/bBWx0c
	 mvD0MRO7OSy+KE259rLI9YqlrIm/B2uQY/6JA5co4zMf4EDoUKU52c1AwHiMgiGjEIUSG
	 VPy734DYY7KGlBG/gWDmBWT6fVKsghjyZdjhSzCEDSVqcVWaqyPfi24xTlGC+WGhbXgpY
	 L6taZm4s+IIpofi6phUARxXxofj6iTSDFw5H61U0h6ZkPABLdoiyjYy8USep8YyU28pvl
	 TOB1yjqv9mS/wg1lnldqOUI8I/bzm0YuHspzuG5Udy+jhWAhLAJ+S6Q2UacWNlDCM0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
	b=VVHbYWYwkPy7TQWUYeywbCVdzcYnLRArDOerhsrAdRJqziQ5nvGlBP0342zzYwj6f5jt
	 YQoMLMrOGveJbqP0WD+4THO3Cow5edPMX/ZaSH5XHpaZ/28WXIHrfzrkS9Ne1BEb3YDB8
	 Tw/A0JObkNpEwGqAi+P8mmDtykkjrbu5d9jLwBLujO1ew90gC1QsakxaP719/iPXLc3vd
	 XnDpL6ti962zvk5soTXmXdFC8Oduaf1BOOS+FEGOhZjuKEqLzkf3sHA74+Tev0GFemo5m
	 w1Zjb8WMa6+OD61x9eJ3Mep75LC1aYCMpGQO4EF2oq5nGzWLGyizhAYEKJ/EvCve5UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzFLw9Au;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A467F606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 06:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A467F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzFLw9Au
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so5841508e87.2
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 22:22:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192531; cv=none;
        d=google.com; s=arc-20260327;
        b=DTIfLtEqEKLUonqiZJKUbyKbUZHgj57GwPA1LX3jKo+Xhf4XBIw+ZuMjYNVlB9VPbs
         9GmJcrWyxPqp9qERaulJDlkscT1cGAF1f89t+Hu4l2Rr19pU4OxgQOk/+UlJmw7PLt+n
         zWLkCln6kWnxwt8u5s33htvgFnEodf82PUp07lbKGm5M+A7bCd2eQs1/bybM2oLf6n69
         39kIXOEmfljsYAgF5K5b8CSdSVbXSaCp6H4SVCDfpsjZuOr4FMnLHtrqSdVr6OoPOdhR
         Y+gDwemQH0ee0IivAKqI97/pTLh3dnAf6Rng/WjlwOG1CgGVcIt46R0w8IsbhsCoTVsa
         y13Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        fh=ekTCMr+gYB/5wQq72/m6nNnYoGf/wORpf09cRSv1yAg=;
        b=kL1luiMUIoaH+l8KEftuzOQ9y27wQkJ1igZEZCq3nij0EfpFJ2EHH61bF9eAfeo5Vi
         A42hOPe+N2TT8ZFfQR2hnYQdLCetH49fgM7UfrS8eVvMdhV6014IkRjFkxYhIEIGbkQ5
         yvLCDJh+sEqvjWIXBIhcdCn2lwr7HBlPiySU0BiBCA/vt69atr/Q449a9xRru5So/v+m
         nHHXNxK3OJ5U9EcRolXZP5utCSj21x9Ef0Wct9Ery3hYOfk2Hk5bqTCtCXseFuJVKnja
         YVVkRsAJCwyCSOO+PXFYFIkBaKczKeU5ordY7RiEPy8XXacpXacmaHeAOsIfSHg6/42N
         fwSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192531; x=1796797331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        b=dzFLw9Au9X+MxU6pEVLSNaWebi2jWFKg1Emd6xcgjqeF1VYxfuAYxGTX1IlW1k3mol
         R6L2SLyo4K0QCYTkKFmhyqYiY1QFrgG9KJvuKDeYA6C8dPzBRacshajePI5MmBlUav/B
         FJNpn974FpDzbxIcGuhAja1c8E39zVsnHnizXDfo+uHt2Y3Wtp1/df+1W5qdOJz9iRg/
         TLVD6K3PcZNOn9+JhDohzKMKBZLXmJ8S5CoyBfzr55mK9APeI+l8t42kpM+apfaW8jUq
         TwfbkbQd7eoz0sjjmYUGAogvAOxg+ykAPOXCt2sjRGPtOsOevRsOZIOF+cDaRiZvoDkA
         NfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192531; x=1796797331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3D1+8wQkZ/HFiI93LzNyfeCrPh5kbaXE77NghLuSoiQ=;
        b=vRTNKU2InUDYJf8ZOb1XsX9ZrAPMGW4W0V3pI62nwVZ+tFQ4ZK+WZb0JEf7aM0WZvC
         WgEOLCLh9TjjH565kmoGMMKjTaGZaTkUAExITXZRiau7GhjvD3G+ZheM+cFCpa+dFY7s
         srJ/fTcf2/GEMMjNgEaqN7YLog2LVl9J4G5TYXNVFxC4+X6Su1CyPedZOYTNmzqqz3TT
         JZNL03YChNVDSYGcz9HIS1/Wva556KKmVEhEi5o7VyL+Tm+47PxtkzG2FFzR/x7OY8iK
         0yycnbzS8A1sZPvMtlA0OdvG/JVciF5k1/v3F5r52UMq65THNfRemlCcpZyxZpyAGvN0
         BKjQ==
X-Forwarded-Encrypted: i=1; AL+hErELZXwjAgFROOqbk0/Ka2brciS5KazOxegGzY03KQyZ1t+EBDlnxOhRdrz20fzRq2bQKjr/YvS6zFC+@vger.kernel.org
X-Gm-Message-State: APuU4Z/jIhEV9SfzGHtS++pxWpFCoi8j29b4+ospwnLXHOJgDFw4ZUWD
	kH9P8zz5XXW0BAHok9amQZ4lbyXmZWxCAanlezkfIrm3vCCK1UQfqKt/WfuVgxGjdj6UHZRdlqh
	N9KSotmXEw6kC2ee7gbtWGlOCV508QdU=
X-Gm-Gg: AZFdTZcB43TPjyBnYqF77tSCOn020cnjlLsB1Ezy6b5L2UhiAvU2P/nuhqhKvYgFTvH
	OhI6/EnT0XJ/jWmozEQ0Ints8W8O4ciDF9ry28gmZQTS1zlksgcax4chlV1LUb+o0Jf1cc1mVG6
	Dd+FlI5SzP3m40SMEUPL9xhG5Z7pOil4mns3oyHzb4w3hcPHhaVvYhgr5xifZngEywjruJGnSYU
	0USIZJjkG+wLw8FSpJ+U7Lp77hDT903xVZaa4en15XivN0LYejIujplKw1NhGn9zztCyxGQXc7u
	/5UkFAklamr9kmGeRIvDKfIIElUSYQhk5DBG1mcXS2UyIChFNjb7xYcHRSzU8sEynWtMgfmL3Ot
	frDIuZ17zr6OvgYEk9gYgpZRn9qhvBFiTasXqYmJtxz3sTyJTvYfutgnGPKcnRLMEyVyzf1qppW
	RiJVFlQ0tEDh1hkYUPNoIpD1hM1/kkWqsjrNtb4HemmpguszychOU=
X-Received: by 2002:a05:6512:6685:10b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c1bc7d33f7mr7233077e87.32.1796192530634; Tue, 01 Dec 2026
 22:22:10 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145718.70868-4-tianx@yunsilicon.com>
 <CAL+tcoCB69Me=4NC5WNUDiN16U_EMeepxGR1NSf0mJ8g6FDiRg@mail.gmail.com> <65f9fb97-fb21-4ffc-9eb3-ee1446cfad8e@yunsilicon.com>
In-Reply-To: <65f9fb97-fb21-4ffc-9eb3-ee1446cfad8e@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 2 Dec 2026 14:21:31 +0800
X-Gm-Features: Aa3M54oFgunSBhrrajRGE8BVOLMbGJTjnT_ThVR7oX6gdEwHL957xlsXulHTo5k
Message-ID: <CAL+tcoDPHFmPe1E_GP9z7F54v5N8zFAmccZEGbS=fY0rFRLSfQ@mail.gmail.com>
Subject: Re: [PATCH v2 03/11] net/xsc: add the command queue
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:22=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wrot=
e:
>
...
> >> +static int xsc_cmd_cq_polling(void *data)
> >> +{
> >> +       struct xsc_core_device *xdev =3D data;
> >> +       struct xsc_cmd *cmd =3D xdev->cmd;
> >> +       struct xsc_rsp_layout *rsp;
> >> +       u32 err_status;
> >> +       u32 cq_pid;
> >> +
> >> +       while (!kthread_should_stop()) {
> >> +               if (need_resched())
> >> +                       schedule();
> > cond_resched()
> Will use cond_resched().
> >
> >> +
> >> +               err_status =3D xsc_read_cmdq_err_status(xdev);
> >> +               if (err_status)
> >> +                       xsc_cmd_err_handler(xdev, err_status);
> >> +
> >> +               cq_pid =3D xsc_get_cmdq_rsp_pid(xdev) & XSC_CMDQ_INDEX=
_MASK;
> >> +               if (cmd->cq_cid =3D=3D cq_pid) {
> >> +                       usleep_range(1000, 2000);
> > xsc_cmd_init() creates a kthread that polls the response ring every
> > 1-2ms, even with no command in flight. 1-2ms means around 1000
> > periodic wakeups/context switches on one cpu.
> >
> > It reminds me of future RDMA support. I noticed there are a few
> > production applications where frequent create/modify/destroy of pairs
> > are unavoidable, meaning the latency there is sensitive. It's unlike
> > TCP 3-way handshake. 1-2ms will possibly add huge latency
> > comparatively.
> >
> > With that said, what I had in my mind is there are three directions:
> > 1. event-driven as you mentioned. Patch 5 already brings up the EQ and =
MSI-X.
> > 2. demand-driven (dedicated) thread. Keep the kthread, but let the
> > submitter wake it and have it sleep on a waitqueue once no command is
> > outstanding.
> > 3. Or drop the kthread and let the submitter poll in xsc_cmd_invoke()
> > with read_poll_timeout(), using a staged delay (udelay(1) a few times,
> > then usleep_range(20, 30), then 1ms) as bnxt does in __hwrm_send().
> > This also removes the fixed 1ms floor per command.
> >
> > Any thoughts on this?
> >
> > Thanks,
> > Jason
>    This is an intentional trade-off for
>    this series. The command queue only serves the control plane (QP/CQ/EQ
>    create/destroy, queries, config), not the data path, so the completion

Yep, but as I said I saw some applications heavily and frequently
using create qp and friends.

>    latency does not affect throughput. This version ships a single-channe=
l
>    ethernet driver where polling is sufficient, and to keep the series le=
an
>    (the earlier ~6000-line concern) we keep only the poller for now. We d=
o
>    plan to move the command queue to EQ-driven completion when multi-chan=
nel
>    and RDMA support land. So I'd like to keep the poller -- I hope the
>
>    rationale makes sense.

Sure. Sounds good to me.

Thanks,
Jason
