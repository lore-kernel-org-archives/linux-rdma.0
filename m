Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567627;
	b=20H4W9o1Q/B0OzMjPXEh9fpWagwTGkIPGWLiVflQYVsisQnhnQjlberePTq04Xc7L6P4
	 ehjwHlriusnh7419iaMLJpWkSLHg49YSrl0deoRAZPOKdpENHuEyh0Fm5VG0znpmO2Nxq
	 uolQ5jD/QvLFjH8bG4qBM9MbUFrxsmwRZXAtb1bpiJUxNa03y7Zw87/UlqiexjwFDMqKH
	 C0ePbuEABadI7Sg8i6FB0gNMU13JktL0IYDwVtDPYFZT+eeuUo3WQDt4Z5Ft4GSLQYivB
	 N0SzRgSAAp+lK3iiMH/G4A2krj56Pt/wSzA9w1iPIeUbLcmzfhxfU52ZBLoneY5Z1qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
	b=p5SH/z1DQ0YyEsVgNcCltT8ZBH2Nch65k746yk3I8Y75AViSN+BlkF9nKT6OCJGAa7Wa
	 ahf3+N957/3q+BZFQKvVODZg1uvldIJ5mSlzokRiwdYBf8RUZWSDW82Lc+5m7PkG17wUM
	 RhOIVHZREAANHpoNY72lWtKEEMRr8AyAEyCTrPpVO64g6h9h0ws2kygOLK05oY631VB/v
	 8c7xgZxhuGLoLDmhPZHw9541J+KbZc8Us5HKmLNNorODWNnwM/bUXWg9YOW2THa1EkWV0
	 3V9S3EqzgiipGOnRMbomXkgVXNfghRUs7xSHlL6JNOKPaVQEG3ZnyhUVv3gJSSz2fTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7pAX9NS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B261606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 18:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7pAX9NS
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-732af8e9c59so3405716eaf.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 10:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798567626; cv=none;
        d=google.com; s=arc-20260327;
        b=L/UQ/FBDE8dl9YXyvgl+AFctAG4eBP9gZmvynmxeLuM24+EedPPOluG7IJnq21ZZvA
         YNI3JvJKLesrNDK0JHul8jZa3SPuKM1YspwfLxqz/MvlhpxoSoLh5aeVSLc9+Pc+h0uN
         dE3OcWiptidpC3q5L8YY7nZREo65u3I+40W/tqswS2Twr8jXxKGhbysPwmgo2Hgfj3BP
         70k+2R9In/+IP+/k0ZhKoD6c29E3aroD3TIvc7D+IpRYoBTNLPCNGSB/faoIwPLqiknl
         WtQH85Yelzv1saEAdwJy7wi4IrGoB51a5ckmaPd9xHWfutGBD127CE4P58hChZhXvRtS
         Cy9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        fh=rZ6P/KdyA7BzkmOn+tmBXHeHRdLYbOm65lZqWplnBAo=;
        b=kn3xow6Zi40R6Z9irvriVZe5mXYERU6n7ypjlNzRAOxSdiPgAXQqNkOAiKcI+Jh+f/
         9OlNt1KVT+O+84EsStgIGIGlCsOSg4SLdrX7iDZ7mdLJlNo2KOZyYJQMRmTLygwrBzlK
         aprCmYTW+/gUH7UK4oMJqhd1JcDsvtG/e2gXU8F9cx2fZj8vnP6qtCf9sdB9cvvME4e5
         pclF4igHQCxi1oUOVAsDTcdrUiaM9Ij+HkSMSoBCMVEsyA9F1FKmdlaEx71y9Z1wl8Ra
         oe0XD/8uyxCjVFstikEoEvM7X368y+o4apQZ/dDDIyHFC0Hm/DLzSRPx7LuA7AYBCOnc
         MpBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798567626; x=1799172426; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        b=Q7pAX9NSIrcSPorZULO7Q2gzi5CM0mPsAQLl1nT0bANvVlS88udRt7QeRuixhggNQ8
         RBJgBWLY9FmNb6TrpuF2E3JeLkbzAKxowZf1PDjSYKklBWllrVYWE6KIEyptGT1YDDXx
         p2GhGiq8ZeizAodSKF43SzQCjbcaqo5GqZIU4LzLgq89/VC656OpCFMW4k4bw21ul8NZ
         xWTVY0BlYaqLhohvNfALda/PmK8/4tMgLgvrKi13YE4Znlf/M6eygjG4R9yI7sOAhhKr
         wUuv9P08yjVTWjSkDWbur59eCSSbO8Udg9jTXOEYhzcWuyeF/fxmOacH2NwkhKmZsw2h
         DxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567626; x=1799172426;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        b=cV0pqBW/vaMsfSLRQHyXcAud8iTeorFizeGEbMc3MNJSsEbj8pjUw5jBKBhyM3qPyJ
         MW70q+V1troukTIjUdC5Vy0c1w6uwiv0D2HGxScsMj2Q5sZKJPpBrSzMlfTNGyEqIl0Y
         3TBsLfTden8E6o39Gz5sDUn7MC6WFvo7uyrtZ+u98E3k4BKOtQynsJ/7P5p24fEepP+I
         YyhnYdtNMuA8Fgvb+TFQKijvo42Vaa9oZRBwZjYCXRpUjcZXqHgjbq/Ql6T0usaRpzyz
         9IpcaXaZYiNHedvAl9gQ3qxSABhvryYjmp22X2fAL2h5lr+UMOTqfDXJ292mta6xGaI9
         GnWA==
X-Forwarded-Encrypted: i=1; AL+hErGIGV5gU1qTfGs58+KFB8jeP2vMTdXRT9Yc11HD1lhxyRkxt1PA2imWPToVbmoPwmKiZ9/mQIXCWgkG@vger.kernel.org
X-Gm-Message-State: AB4q+uHUXjd/uprVdzLpYjv9aFGwZiO157/FAU4jWQq9SvK+w2g7EHbo
	X4uy8wXNobsN1hvYetz+i07PyBp/0MpvV/UpaOveA7D9J56zZz4DvNVee5XaD+qcAMkPpcg28ue
	w8EsoCCdWBHeelCrYMrzGhs5z1iuK+qFHz88dTJ6c
X-Gm-Gg: AZFdTZfFAHCU6Ux2sde8A0AQ9oBjhQ+hypYq8e4XTV6Iit3JCDIMXRXrplXsfxSVfZO
	zyRpkeUvrgQUqmo/RsqI9Pe8pMduH7DjO3xHAxvxmeifQ0Vz82FUfe53oZjEZMqix7N6Bl2AP+x
	AG3K+8ZG3XzmAeOtbJKi+FlQXdO2iMkC7e9MAX9n+DTTLCQyL4t08Caxn27UQEtcUWp2xLaW09A
	S4uAjkhjBXuu4xaMG7fiYrSupvPlgAKTO3LMSF+avSe0KTbQq5fpNNI/bd9oXveSck70OqlnTUX
	d3FR57VjeRC6PR+pqq5F2+hiH6lzhxe1TNqd5zyXFbgl/I/sfq5LMcWTUz4IED5yUeOnwYRvsU5
	RNPE2k5xTxStVaQoWtI8FIG16GPfxe+fDDIABLcB8+Nzf7dh3Z9ljWN0juOAf3mUDTsbn7TWHPl
	Ps/c6IBHMBLBem6dlT1KgVCJyH75mOFRv4tCjXHKJ5oRdoEnXYEIeYMZlA
X-Received: by 2002:a4a:d1e6:0:b0:739:5d3:e85c with SMTP id
 006d021491bc7-73ac720c046mr13321907eaf.76.1798567625591; Tue, 29 Dec 2026
 10:07:05 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com> <20261217225428.2470806-3-rathodpriyank@google.com>
In-Reply-To: <20261217225428.2470806-3-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 13:06:53 -0500
X-Gm-Features: Aa3M54r5DEgGNBp6FOtLyazqmgjDcD8aScaYTZgEQL8E-ShqEeDmvnMtIY5mtsE
Message-ID: <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am not sure if this is the right approach. Can we hold off until
the existing IDPF/IRDMA reset fixes[1] have landed then re-evaluate?
I think most of this would look different on top of them (see below).

A few concerns I have:

- Reads from a device that is gone are expected to return all 1s
  and the driver needs to tolerate that. If a platform turns the
  UR into a fatal error, I don't see how the driver can reliably
  work around that because the device can go away at any point,
  including between our pci_device_is_present() check and the
  MMIO (so all of the checks are inherently racy).
- pci_device_is_present() also returns false in transient cases (RRS
  after a reset, link down during recovery), so "unreachable" can be
  latched for a device that is coming back. I'd rather not have irdma
  infer this from a config read at all.
- This adds ~60 irdma_pci_unreachable()/irdma_latch_pci_unreachable()
  checks across 9 files. That is hard to review and hard to keep
  correct as the driver changes. I'd much rather have a single
  notification from the PCI driver.

Regarding [1]: it adds events from idpf to irdma for reset/removal and
makes the destroy paths wait until the HW is known to be stopped and
then succeed. A function that is gone is the same case, so on top of
that I think this could be reduced to idpf telling irdma that the
device is gone (it is the PCI driver, so it is the one that knows)
instead of irdma probing config space. It would also avoid failing the
destroys with -ENODEV, which leaks the pinned pages for dereg_mr.

Other nits:

- This is a pretty big patch. I think the atomic AH create change
  should be a separate fix (good catch).
- The commit message is more verbose than necessary.

Thanks,
Jake

[1] https://lore.kernel.org/intel-wired-lan/20261214234204.3449583-1-jmoroni@google.com/
