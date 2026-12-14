Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288974;
	b=2ZJdNlfnS8tx6E3JuG0RoXyqPN4earqdLXk2xrAg1xCRyDBCm3q58dUR6jrPeDMyEji/
	 sRKFdyv/GyFIxQMmT5wL/LuHZx/G/MIL3uwipXFx73hqtZxxpMdojmnemBBKP3N6oyFxz
	 a8Pg8LlY6Cxr073liRYOLjtCb8rAB4q+CTbwPnu6BTNl1IgSiAxq9Ug705aUFsKBpm/5P
	 leYQtIgTi4pDcLG7hidk4sSm67n1M9OWiUbAcBlXBoVrwcd3lMOjfcn7nMeDGTJ3+a3OE
	 8irYedrJcMDs0QhzF+xGDFl/WWtoS/aAIGszjd86ozZuu8AbXT5CvAmRjtVRNS6e+RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
	b=Gi+RvSjyANHzPxM2gjEcg67VV3U/sRR+PxHs+TZs0PNy6GFd6gF2LdrZakihqYyOojbG
	 HO3EAz608TBJW9G/PO53zbiWjN6+eHcRPLH24tlDeiL9zT/5MeYs/wOMO3NVxnmNm90OU
	 x9vIjqp/Bxg0JgaKkwzPB+3u/DgFXID9o+PrzPvWRDG8ld7AP16S0H3yMeFgtq9zxej59
	 a8gxSTO7UBy7WnVcc6X8X4mtb1DTerHgLD5oTFopDlkaqHYLcEv56QV/SNVJPQzhnVixP
	 EakkNSDLGVGZ6z2xYDAmeVOYFoYhdzZDtmAyUe1lFoNaMc1J+tMoLGyZVFzyRlKs7+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pjzyherv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B70E606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 22:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B70E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pjzyherv
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57ed77076aaso53070b6e.1
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 14:56:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288973; cv=none;
        d=google.com; s=arc-20260327;
        b=ONcFTkEU+Iv2JaFfZjpxhGLJdkf4v8NPzdKqw1ORUoN/G3aumF3XNsYzTqvC+EjDo7
         JzMgKnBt4nUBYYcLBmKfpd8XhsvjDcX9swMN5I9ncFUtHdVN8EGQRpdkhphKNDiIYyce
         LJS7r8c09dK21AHFO17I4QNLdFYpJTfzXQyjl/0VqO5bGwx9V0xrRsZnT81dfR8Ac4QM
         EEhknh5e6RTPfi9P4VtSS9qWzHJdVARWXWpCfkw/tPrrCwozhONfFRvEHK5j7jlbL39J
         +cBbG13ZgLS6fRuaUNW91zo1QJ3EJe2dNrOsAmJGbJ/n2QUdY8wzTneyrJqKHutgJDM4
         PHVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        fh=JUOT4Bi2rsWo+gTYHqvADAP04mduw+gs5isTRXlGywI=;
        b=X8BUFJU1hT9o2sWbUyQHJQkAcmSeyGkxUE63PKN7IQor4YL73R+32mJhZPaHFRIW+w
         DJDv5J791pOC57mtoyV4tIEN1nY/DRxJRjzoUFBb8/JLBW7brPFWbTXdn4Xj+Z3Bg6R0
         UBtkkV4ItqaKQuZ3IaoN4+fQkPXsk3KCUBmPtrLT38j2SO30mt8gj39JJWodm4Nk0WJY
         H2UdtmCJdfWsR42nD8sjSsG+osJ073Kx6X+zdrKam5iIiz/q2Ka955YwM6nXvKoxxSMk
         R1XkUm5ThFLopavreEJAgB+FIkQ+AKptrWZgB3qPydtdwVDbUlzlcu2zSa++TJjBldSH
         TreQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288973; x=1797893773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        b=pjzyhervO8DHoNbC/y1BD/6DJHJ4grnatDEs+fJRAjrxp37miWNv0c/rdzZgWs1xhO
         plWPreliz/Ve6wNBSWGPd33V87W4opNrP5G3tzfseJxnRyDAh2faavKCi0vh1kCuRi3u
         Qbz6Q7/zB/PCMRZT0pHk0GZHQCJZY3K46jZg+S+mY6pg4Z1/NlU3a9vEu785RkfT1dJu
         XBljKVveaLiLgW89KR/6Ae6pap+EBD0ZN81XbpbChNNK9xO7VISpA556ZSSAVjJChhbo
         yDXjzuP2GO3zSDI3MEzp1VFoXQM84+Db8teSA01BKn8TDC1uQHvLONfBrddXxfQxsiX9
         TXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288973; x=1797893773;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONa9U8+Y/y0eQSOVlIB1/JzdYo681zg/p6zVdHykMJM=;
        b=eZbWlINggdLE/JetkzKQmN4JOFOnF00UYfCSL6aRYrhqo0aFJDk3njbuy5J2eiWdn8
         4sBrG6wJU1k5yUgleqOhIvlYtbXysJRbUJIXgJldPfjixW0xLP0+ag1Nh+f3E7zJIUeB
         HrVZAF0GVBpbxU3batOl3ZbNiRL8ebnG2qFwWqTWKcXAKRA/1aBYKGzqsj/kgE6zepKv
         WvFcPRk2bxW9KlNRj/sx3pzIMLcwsgcwIZJViIGTTajBYVWMsu/AXtGntKhmCly806aU
         aNz3s5t0SN1W4BTpY1MnFo7bKm6InP3U6JnMajrtpBDGLaX59oc95cTDHJa4jL+VRHm2
         eVLQ==
X-Forwarded-Encrypted: i=1; AL+hErGCl0UXNB7C8ys+5KDm3nx8IX/+IaMCkSSW3cn1Ojuik4TVaCRKMoM0VEM84OnlwWj86wkATyHUwpUb@vger.kernel.org
X-Gm-Message-State: APuU4Z/zoi+LQr33gYzVIPHrWiwZ4US7PL175lgKfXBsLjtOmW6w4xVQ
	ljeY86V0pEwQc2tOY0cWUyLDhJ1A4I1I1TvmD17FwyN0LMKCqm00KdQPykofm9OZE+4wSWr91DE
	jMQzV9aElRt5uZVqjrqbLGzOADjZxp++DH3b1i3ab
X-Gm-Gg: AZFdTZd5Tuo4nIp6vk+e751Lg6TLaFnlWxRkEUxbLLjKTRJwkgZoU9APfI9NcpAMB/1
	LnYrTnRiPSicioks7P8DR1OVtPdAS07V4BdI57I+haM++MUoouEP/pPfILSvkE/qnIVq9jnyMYp
	8klidZneh/iiLsSc/iN7IwfxwKJ35iCzKMaFnZAK3US88AQLQANtbEiRebHZtdm28kRPP1ulk7x
	ruDhImH7juzm20uU/82Zskoq4OPxAHZDhiknhJTFyHltLBHdwgtrQtV03sDgkrmujiq0R6G7E8C
	iYgmyzWKU7t3pgOW5zRlqT0mgBpMxoHkvhvkKxbftevAzfmcafUV2A3Se9w+VKkeKMGF0Psn8E+
	TXkJPN74LXgDI4T2fxWlr07bFownlwlubQ5/hJu4XJ5KdMY73Yg3QvUa1eMa1/VrviQs/8UHdUS
	p2pavh8cWHFOes31JLUs3ZFPh8bg/G
X-Received: by 2002:a05:6808:151e:b0:4f9:6348:cd3b with SMTP id
 5614622812f47-580405d6871mr286171b6e.41.1797288972657; Mon, 14 Dec 2026
 14:56:12 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com> <20261212022755.747945-3-jmoroni@google.com>
 <sashiko-outbox-266219@kernel.org>
In-Reply-To: <sashiko-outbox-266219@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 14 Dec 2026 17:56:01 -0500
X-Gm-Features: Aa3M54pJ8YDrZIQrFE-VDBEelo2PoD6MwL6jpGpadXYXXdpfophpsBI5BP7Dtqk
Message-ID: <CAHYDg1T6_t7U2p4h9B2=bM1YLqK5otJL_oPJq9nZ+-NPN8JOMQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?

Yes. This is the same case as the device_lock finding on patch 1 and is
intentional (see my reply there). It needs a manual unbind/unload of
irdma during the reset window. After the timeout the dereg fails as it
does today; the series trades an immediate failure for a bounded wait so
that memory is not released while the reset is still in flight.

Thanks,
Jake

On Sat, Dec 12, 2026 at 9:28=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/irdma: device_lock inversion with AFTER_RESET in
>   ig3rdma_core_remove()
> --
>
> commit 3f4abd2dcd2706903520cc24e4e9db63663ee0bb
> Author: Jacob Moroni <jmoroni@google.com>
>
> RDMA/irdma: Wait for reset completion before releasing memory
>
> When a destroy CQP command fails due to a pending reset on idpf, this
> commit waits up to 30 seconds for IIDC_RDMA_EVENT_AFTER_RESET before
> returning success, and completes the wait early on WARN_REMOVE or during
> core removal when no reset has started.
>
> > diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infinib=
and/hw/irdma/ig3rdma_if.c
> > index b3e49e5bef104..e7a88e0c135bb 100644
> > --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> > +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
>
> [ ... ]
>
> > @@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_d=
evice *aux_dev)
> >       struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info=
;
> >       struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> >
> > +     /* Reset events cannot be delivered during core removal. If idpf =
has
> > +      * not started a reset, it cannot start one until removal is done=
, so
> > +      * stop waiting. Otherwise, let the destroys wait for the timeout=
.
> > +      */
> > +     if (!rf->hw_reset_started)
> > +             complete_all(&rf->reset_comp);
> >       idpf_idc_vport_dev_ctrl(cdev_info, false);
> >       irdma_ctrl_deinit_hw(rf);
> >       ig3rdma_decfg_rf(rf);
>
> [Severity: Medium]
> Can leaving rf->reset_comp incomplete here invert
> device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?
>
> During an idpf hard reset, idpf_init_hard_reset() delivers WARN_RESET and
> polls for reset completion while holding adapter->vport_ctrl_lock.  If
> rmmod irdma or sysfs unbind enters ig3rdma_core_remove() in that window,
> it holds device_lock(&aux_dev->dev) while waiting for AFTER_RESET:
>
> CPU0 (rmmod / unbind)             CPU1 (idpf_init_hard_reset)
> ---------------------             ---------------------------
>                                   mutex_lock(&adapter->vport_ctrl_lock)
>                                   idpf_idc_issue_reset_event(WARN_RESET)
>                                     rf->reset =3D true
>                                     rf->hw_reset_started =3D true
> device_lock(&aux_dev->dev)
> ig3rdma_core_remove()
>   idpf_idc_vport_dev_ctrl(false)
>     ...
>     irdma_dereg_mr()
>       irdma_wait_hw_reset()
>         wait_for_completion_timeout(&rf->reset_comp, ...)
>                                   idpf_idc_issue_reset_event(AFTER_RESET)
>                                     device_lock(&aux_dev->dev)
>                                       <-- blocked until 30s timeout
>
> Both driver removal and idpf LAN recovery stall for 30 seconds with
> adapter->vport_ctrl_lock held and LAN netdevs detached.
>
> When irdma_wait_hw_reset() times out, rf->hw_reset_done is still false
> even though the reset already completed.  irdma_dereg_mr() then returns
> -EBUSY, triggering WARN_ON(!list_empty(&ufile->uobjects)) in
> uverbs_destroy_ufile_hw() and leaking the pinned user MR pages.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.74=
7945-1-jmoroni@google.com?part=3D2
