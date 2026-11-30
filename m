Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024166;
	b=hBMe0IrrGimIM9mxzTJnxQhPPW2mEJYKVtWfr3ueaDtCslMuP4+m5N4zUrgJZWuALdd4
	 hilXlVNVt6PcIUWIQ4qBPmmYe3NhEvxGywhA5ToI78OMlNizqIiPtqYZPQwR62kCLKZAB
	 TXW+jjMTA0qVCM3itLv3bZYuBQsqbC2WqEB9F5P6cihJNgae7pYJrhKSr8Bc8eCCDp4Cz
	 01Jqwzln0Po6psN/dURiQuXZFGUDig3Kwo+fHdP30Mze6S9s9/JYXfMKqAO8vb44zp3Y/
	 95oSQZ6EUsWahR5ZDxTgrWarjkAH244s5ST9L8twC6NKBjPJAOE47glUeipwQ6fVIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024166;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 X-DetectorID-Processed:Content-Type;
	bh=3F+vNI+E1pnRN0TikKWdyAijvxxp/XZf4nGZbrqPtE8=;
	b=1z9jxLZAleQJYHz1v+6Bqq4zOBKEQvxDgC/ha9fc9pGmz4o9sZIv0D9mRm3ZTxpwG56F
	 rvbQiBtUCLC7wUwXnXund4Q5FzgcZlWJB08KUsFv3HEau+FiE78Yd4LmE7MVKF1tQs3X5
	 +PJQyMgClpBbQefR7aU+AE1nqztPE985Vr9v2Is1ghea1ENW8prruYMBj0i7lx1taCclV
	 agwtgFVhrWrJ6GSw0pF9BkDY3vjG2OYCoHHsEnMCFZGqx/USR4ti1DXP+7Z/6OdRNIhgg
	 r3D6YLRr0hBvtqVS5ej+SxFd5ZLdEYdLQpRie4aeMVlSiZrBQgrssd4sBBo/jZNRqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GjSqv6GD;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA37A606A320
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 07:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA37A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GjSqv6GD
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6194733a12.3
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 23:36:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024165; x=1796628965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3F+vNI+E1pnRN0TikKWdyAijvxxp/XZf4nGZbrqPtE8=;
        b=Sww4Cc0Wlgnpj1ei9OL41ZKCH5lONEMiJujBmJjGXd2YDraepA9sI4fTrcWp/kPYDe
         0LZNT2TGTPAiwTFUyp/6CVRKaP3yd7Vs/8ORZopKZ4Jj3hax2nKBXdYfdTpFonN16U5u
         +0ckJU/mprOZau+y/AmTj8g+XAxnQCOtwVbIf03G2SDzBQAxBlwaOQOSZFd7077l2Crb
         GOPPqdz5SiZO2zjBPGVqf/NQTnXDbZNDEWqrioQgKm11InPf9rLzZsaaJiYYv2ZBnIRl
         x26g/7K9jHdmPrugJ7WMGvdKJXdQIiZu6wEbDYpREnsieP8QbYitMp2TLJb6Jjcs8opN
         BKKA==
X-Gm-Message-State: APuU4Z91KjvusHKH2lALaLKrgrzd45gFqvGYEHKdQ+CFHDcUJqkeyCw2
	RcBifeupvE6Q3d4J0rIlCfD8bkG+yDpJQA/D6BSS0k/HW8KxCJuYxwJV5OtUMh3qoG+atvVQ+Oh
	4dkzVDOGwGHTRfKiBAqZ/SZTmmrrzD+5ca8g1wsNjGnEzKml+3r07hrOs+ochhmQOoGzwe1Mh+5
	OjLbfYrUghahlsLF2UjrF5CqZnOhOfPXcRZ2eRrFSrKlU60164LXguHPyDmgAuYqJ8RyppbF2iZ
	yfhF+vkDjl/TvXy+Ez4
X-Gm-Gg: AZFdTZeBzNOVodjx2aQd/VfjT5kfHJMO/GgMZAZZIjvAzCt+ARpVRTQdMTEP7NMP4lL
	p11NJdYyz5v8DLyo9X+bmTmqJLTuHRsL4zoeRl4gAT0mrTqXOAOI1Mpfo0CQR0naKXBscHwK84Z
	nOh+u7Rzdo+jR+Lc7u5M01lkwwY30xoihanSuXdqWWpWqsEErK/dypCIP1S2omP/w6mEcRxi4OQ
	IfMFDBVzOaXUox7g3SGF7urujdYpeFVyoyGY/ki6JrOc8fTtjrMy1BItbLalm4DULzrPzFP+7rc
	pwiOTncLGzuljSoKCRCG/tOH1DM63OmepPWL4QQE7vTXPR8pSi2x34EN0YpDJFppcanZZWRi3Do
	CK4bNWRhlzpM0wuwZ3RHp5EwT2/YnEChtulRNyZrhpDKFQ45Ii4sOzDNnzAbyoEXKdFK15rETbL
	uZHreHRj0iM4AHkfJPYvCyz/0kavYxFRcYOdeo
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b41c94df73mr33932150a91.49.1796024165185;
        Sun, 29 Nov 2026 23:36:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff51aa0sm9323929a91.2.2026.11.29.23.36.04
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:36:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8628955a085so9742432a34.3
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 23:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796024164; x=1796628964; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3F+vNI+E1pnRN0TikKWdyAijvxxp/XZf4nGZbrqPtE8=;
        b=GjSqv6GDQpypS22Xz3h9YtIT6yeO2s0W1GYI5Pz83jZDQC9FkSVxH05+63xQWaJs2V
         TqoID4b18oigfrG/SAqnzrie339dEa0yzNlrfONWl90/PJAFjs1RAtlWDcs19bH7kNwQ
         QOWJs6RD12yptQH+n6toMV5ATW8zFofp+5v3Q=
X-Received: by 2002:a05:6830:441f:b0:81b:9d18:75a with SMTP id 46e09a7af769-863159e9be6mr33008375a34.21.1796024163815;
        Sun, 29 Nov 2026 23:36:03 -0800 (PST)
X-Received: by 2002:a05:6830:441f:b0:81b:9d18:75a with SMTP id
 46e09a7af769-863159e9be6mr33008363a34.21.1796024163318; Sun, 29 Nov 2026
 23:36:03 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129232105.358484-1-selvin.xavier@broadcom.com>
 <20261129232105.358484-5-selvin.xavier@broadcom.com> <sashiko-outbox-239898@kernel.org>
In-Reply-To: <sashiko-outbox-239898@kernel.org>
From: Selvin Xavier <selvin.xavier@broadcom.com>
Date: Mon, 30 Nov 2026 13:05:50 +0530
X-Gm-Features: Aa3M54q-boQvM32Eb91xHveYWLzuxD_H4bLW4fEzTbH49KJv2L-5xwiwJvYQAG0
Message-ID: <CA+sbYW1V6gfOxtwtU79qpQe0pquFXpgwjC5eo60xmCFSRhVPuA@mail.gmail.com>
Subject: Re: [PATCH for-next 4/4] RDMA/bnxt_re: Allow user library to request
 STATIC WQE mode per-QP
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000005145880661797665"

--0000000000005145880661797665
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 11:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] RDMA/bnxt_re: wrong RQ WQE size in bnxt_re_init_rq_attr() for
>   static mode
> - [Medium] RDMA/bnxt_re: invalid max_qp_wqes check in
>   bnxt_re_init_sq_attr()
> --
>
> commit bbcf0cf8e78f812d2c2f6e6894a2f9c446265041
> Author: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
>
> RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP
>
> This commit adds a BNXT_RE_QP_REQ_MASK_WQE_MODE flag and wqe_mode field t=
o
> struct bnxt_re_qp_req so userspace can explicitly request static WQE mode
> per QP and size the SQ and PSN/MSN table accordingly.
>
> > diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infinib=
and/hw/bnxt_re/ib_verbs.c
> > index 92d8995b58952..6905da9c8f1d6 100644
> > --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> > +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
>
> [ ... ]
>
> > @@ -1598,16 +1602,23 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_=
qp *qp,
> >               if (rc)
> >                       return rc;
> >
> > -             /* Allocate 128 + 1 more than what's provided */
> > -             if (qplqp->wqe_mode !=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> > -                     diff =3D BNXT_QPLIB_RESERVED_QP_WRS;
> > -             sq->max_wqe =3D bnxt_re_init_depth(
> > -                     init_attr->cap.max_send_wr + diff + 1,
> > -                     dev_attr->max_qp_wqes + diff + 1, uctx);
> > -             if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> > -                     sq->max_sw_wqe =3D bnxt_qplib_get_depth(sq, qplqp=
->wqe_mode, true);
> > -             else
> > +             if (uctx && fixed_que_attr) {
> > +                     sq->max_wqe =3D ((u64)ureq->sq_slots * bnxt_qplib=
_get_stride()) /
> > +                                    sq->wqe_size;
> > +                     if (!sq->max_wqe || sq->max_wqe > dev_attr->max_q=
p_wqes)
> > +                             return -EINVAL;
> >                       sq->max_sw_wqe =3D sq->max_wqe;
>
> [Severity: Medium]
> Does checking sq->max_wqe > dev_attr->max_qp_wqes reject valid power-of-t=
wo
> static SQ depths?
>
> In bnxt_re_init_qp_attr(), static fixed_que_attr QPs require sq->max_wqe
> (ureq->sq_slots / slots_per_wqe) to be a power of two and allow
> ureq->sq_slots up to BNXT_RE_MAX_SQ_SLOTS (65536 slots, or 8192 static
> WQEs).  However, bnxt_qplib_get_dev_attr() sets dev_attr->max_qp_wqes to
> BNXT_VAR_MAX_WQE - 1 (4351) on variable-WQE devices (Gen P7) and to
> sb->max_qp_wr - 1 (one less than a power of two) on static-WQE devices:
>
> drivers/infiniband/hw/bnxt_re/qplib_sp.c:bnxt_qplib_get_dev_attr() {
>     ...
>         attr->max_qp_wqes =3D le16_to_cpu(sb->max_qp_wr) - 1;
>         if (!bnxt_qplib_is_chip_gen_p5_p7(cctx))
>                 attr->max_qp_wqes -=3D BNXT_QPLIB_RESERVED_QP_WRS;
>         /* Adjust for max_qp_wqes for variable wqe */
>         if (cctx->modes.wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
>                 attr->max_qp_wqes =3D BNXT_VAR_MAX_WQE - 1;
>     ...
> }
>
> As a result, creating a static-WQE QP with sq->max_wqe =3D=3D 8192 on Gen=
 P7
> (or sq->max_wqe =3D=3D sb->max_qp_wr on Gen P5) fails with -EINVAL here e=
ven
> though it passes the BNXT_RE_MAX_SQ_SLOTS check in bnxt_re_init_qp_attr()=
.
>
> [ ... ]
>
> > @@ -1743,15 +1755,52 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_=
qp *qp, struct bnxt_re_pd *pd,
> >               return qptype;
> >       qplqp->type =3D (u8)qptype;
> >       qplqp->wqe_mode =3D bnxt_re_is_var_size_supported(rdev, uctx);
> > +
> > +     if (uctx && (ureq->comp_mask & BNXT_RE_QP_REQ_MASK_WQE_MODE)) {
> > +             if (ureq->rsvd0)
> > +                     return -EINVAL;
> > +             switch (ureq->wqe_mode) {
> > +             case BNXT_RE_QP_REQ_WQE_MODE_DEFAULT:
> > +                     break;
> > +             case BNXT_RE_QP_REQ_WQE_MODE_VARIABLE:
> > +                     if (!bnxt_re_is_var_size_supported(rdev, uctx))
> > +                             return -EOPNOTSUPP;
> > +                     qplqp->wqe_mode =3D BNXT_QPLIB_WQE_MODE_VARIABLE;
> > +                     break;
> > +             case BNXT_RE_QP_REQ_WQE_MODE_STATIC:
> > +                     if (!fixed_que_attr)
> > +                             return -EINVAL;
> > +                     qplqp->wqe_mode =3D BNXT_QPLIB_WQE_MODE_STATIC;
> > +                     static_req =3D true;
> > +                     break;
>
> [Severity: High]
> When BNXT_RE_QP_REQ_WQE_MODE_STATIC is requested on a variable-WQE device
> (Gen P7), does bnxt_re_init_rq_attr() compute a 240-byte rq->wqe_size
> instead of the 128-byte static RQ WQE size expected by hardware and
> userspace?
>
> On Gen P7, dev_attr->max_qp_sges is up to BNXT_VAR_MAX_SGE (13).  While
> bnxt_re_setup_swqe_size() explicitly uses BNXT_STATIC_MAX_SGE (6) for the
> SQ when qplqp->wqe_mode is BNXT_QPLIB_WQE_MODE_STATIC,
> bnxt_re_init_rq_attr() passes dev_attr->max_qp_sges as max to
> bnxt_re_setup_rwqe_size(), which forces rsge =3D max in static mode:
>
> drivers/infiniband/hw/bnxt_re/ib_verbs.c:bnxt_re_setup_rwqe_size() {
>         if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_STATIC)
>                 rsge =3D max;
>         return bnxt_re_get_rwqe_size(rsge);
> }
>
> This sets rq->wqe_size to 240 bytes (15 slots) instead of 128 bytes (8
> slots), whereas bnxt_qplib_create_qp() programs firmware with nsge =3D 6
> whenever qp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_STATIC.  bnxt_re_init_us=
er_qp()
> then calls ib_umem_get_attr_or_va() for PAGE_ALIGN(rq.max_wqe * 240) byte=
s,
> failing QP creation with -EFAULT when userspace allocated 128-byte RQ WQE=
s
> or sizing rq->hwq.depth at 15 slots per WQE while hardware uses 8.  In
> addition, cap.max_send_sge, cap.max_recv_sge, and cap.max_inline_data are
> still validated only against the variable-WQE device limits rather than
> BNXT_STATIC_MAX_SGE (6 SGEs / 96 bytes).
>
Posting the v2 with the fixes for the above issues.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129232105.35=
8484-1-selvin.xavier@broadcom.com?part=3D4

--0000000000005145880661797665
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
zJH6Ivyz2skA36zh/px/UmF2ORX4Y0CY6GtU8/vxuN2j4rd2medlyifwALUm+KI3SsD782IwKLCf
8bNhYGiw4YxsbyX7dV7O4SNQc5U9ktrSKH3D4SuTnK/xdjca5PiNI2NTcBVmP7+u2bvVLdRqISop
9dpRkJ6xxhGJjxakljIxHdcZLXltxX4YM0Onf3agcjY3boIqnVlDjBwSZX674ZU+YVrcIlcRcqs/
W83e6PmIRFwpkKOhuLNKSpW5mZoEQdpnxGwE9U7qLGECAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEac2VsdmluLnhhdmllckBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFJA9fV7cOoiN64ws5XPC
J5qtayo5MA0GCSqGSIb3DQEBCwUAA4ICAQBFCIF4AxAiXVz6gX5YfFEbIYtbGFifcfe+QGc5cfac
CSzIrQWUPXAYAef3G5WouD2AKwa2tPGJgK2L7n1r2W4NIvr93588EDVnGgfMfWaFsB8VlLsPlH8Y
fLfaTdN3OQPnFFp54yK9wv8AtTIiTQcailMw7QX5x5GE6HVZElxf0V0Ljc2NrUQLoYzHzAU+sysl
6JQzomxjIfuXiIiUfmnWQdhO95kQchRdOUAaguLTV+RRfPZ1p54dRmgGEpJtzjGLdsrLkZ2rCN5j
cOTTXyxJmvlgm9jfT0Uy5SOPHdq1jtZbQyXrNT4fQ07Odmq3xQCUTi+a59IiC+6V7nFJ8zyCSk+p
n/iGouvun/owYzTmFxB6sVLWZcaWz2Ufcm7b6nOYV+pwUS/n6+6oFRKmGLrl0CRCF0AOph5p81aV
kgKuS5oXBoDefJfjKHuu5lJVelBx3n++iMGMW9FWFmXErCHy2d+L42Raai5X2PL8jAmh+lpPRDX4
CT9jL6xWM5QkCBtxyVKuxGxxUY2wczmVcQ1nGh9mGghI04Scs4OtE8Qh9LMOe2PXzxcV6lpF+yay
B3fwJWxl7miwNFjWuu9M6Z+rcjm3JF5srcAu2fp/VzQD4AE5Kq7ywukMvlU4Y3X2t+D2eU1DH8pk
c8mM1CtQWfWUboaoLABVmYmYfihDvTURkzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDDy76dRYp65lyF2c4zANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
2LVDT7bLuqpUkAQU7XKjHbG1ZO1yUthZGdRwIhsXlREwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMTMwMDczNjA0WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAtNXEHIKPI1luWWesn3i8lakA1lAqirjylhT3
YIx/1R1zVN9YIL0Lx58RGxtIkky2BBa5t0re3/+4AX94VWQxw7pWbKYgXHp577pv8wWgx/ybTyUU
8Oq4qc+HnBJIHTUWD3Io4lfRirugUznP9ZrFWPLxEoIm2dFtnlll4a6ycjXHr4wGQ31EymkSm5Sb
m27JMgbc2h4+mnCwAgUNsiF5rQmQi99WH80gcdKO8eUEJ0yQFLu2ZAJrcon3Ys8AteKAJucohiJE
KV/vts0KZIY7FCcDbghvE3gAyccxEB/rFgJBvaLEjuXXQLAD6HxvzF9AHPfONC7W0EaspQbKP98X
lw==
--0000000000005145880661797665--
