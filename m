Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571923;
	b=0KwP1XT8/5oh5JpxjkuvCzxbpPSWHXb7PGBhkyN3ZaIa0Ro/wTevX3GCKU2BSc90BgCd
	 GsTmoUdxdBvkgJuAjKT5LjGQQEWWX9WzAD1C32Zp9ZSSZyL1RIhmaSxD0bV6fbQMmqQaI
	 Ucd8XEZJijidjFBQ21n+za4w/3o60b8lvFzQCKj0io4Rza3AlPDFn4GF0wyuv5I1niT8Q
	 UjWV7HFMAYaQulAFwX8vZzjozMSAEhWG4af/krpYpfEmD487wJCReg2pYHKqrmmh/NfCR
	 2WMgrp8xcDKyRi+ra4CSJvNI0nKvrF6FLjDfpxzoK5gU3rwCFwilTKxfaCi0odma0dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=Tybp5IP2Ae7GYUVq+oP2TRqZRC6zs+VB2sq/5sIQXmD+U1aAKD0KXLw1O1RULIimTI9E
	 STaRs3+BLO2g7wlF3qPWNyzN7YbS7zbDM5uDHl7l0PJU88IDOFAc9tN5S2McXkRKL5v/d
	 pjZrX6NqUrck7wqpol7PtfmxnUWfg+VB/JhwlvkOQaGPKZgvfe8SYvQmqSmqqVOkuSbDq
	 b44bR4yk3+qeo/oEugNX3q0vo3YtLIhbgFFr2K2cVPveS86tGQ5q28WS1HUmwud2TqoNP
	 UlP14FQr08E9kbda7uhE6gp97VGyoJK6p0sfLUwBp6+dqqwZ4WeKgyWF6QDBl9wi0+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bZmt/lP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18EA606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bZmt/lP/
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-5135e1fcd25so4736580fac.3
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:18:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571922; cv=none;
        d=google.com; s=arc-20260327;
        b=aBmnsPneGZdMg+l2w8pq9W0YfRqwz1nKn8AmgPVlP7VpOzBY9TchfqMQLqKe9i0G12
         2IuLtSGygtx9GB55q0eaIbgplMVcM3oKgr0llBsBy2pfX6aj8wTNeYHnygp+WTjGrnmR
         gz8ow44hnWPwj+cDGHjbpWbAPCK89AMs5o2JSZUvMxUsU0ra++OmLT5BnUSlVGMjdvsI
         wqCTKYfem27wrwVvaDVCieHkYplC0jBBKK5AQWMyQg8NDYjxHt0af13Iw8ocEM8vQjeC
         MJ87lavz0SaxeuTef39H7/KRO3p/lWpspK096DmFzTVBd6NC38wQGJ0mghXFk3braTKl
         y7zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=HOz2DWyNhH9Jp+t27ITy8xJQEjCZfbO7+A6YRRcn5g0=;
        b=iBtXz7wmKeJ4913dkWZEcaretTl2i2i3hxCRHbMWLDMa+roKs2fqHMDMqahb+iR2G2
         f+wVHaOzD2ONOlP8mG/lw+c/1tWDltZwdWcd5RurVCHrSuyCExuM9P1Bl/Z1Zt8Z+Adn
         6/HDY8t3QISW05DFlfvkNHDylu+QWdQGQGI7pA5o6bcffidSl+SeIKdYZ8giWEhD+kR2
         y4O6hV4uq4m9DWUQt5XfS/6S0n77hgYoQ2t9p0/OElPKU9aUQLTuYKR79klhMmV10NXc
         fB7PJ3gxlR8G5jcrGi8ArmrpY0U/si7P8/pcBlXnWvFL+3ZuR7u0miOJxnQlvigM6l+c
         7qpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571922; x=1799176722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=bZmt/lP/XryZ+DGF85c3wHb1Pi+1fOxT1SXmdX9fgj0/7Y/YfyAROQgQRy9gl0dIED
         z0fVdjbIayNXGqmMEnKDpmOqB5t0tZFLfU0oq7KW0sjZq5rgGIrQch/oa8vWIgNN+D95
         NKdOLKmppzput47QLj0hE/sPKpfU3uS0HHTWtD+qj/GepZ9DfA5X7BvweV5tLcfIZFoD
         x/CjPzEfQM3DCzRJayS0RCHVDiqTPbN6FwSPwsjzhiDDVwQtyI3NItRLksxgUgqO84k/
         cINvocH+NHqTXV+LM0CMS3lAmu+jQfH/xKyBXHf8M6UiyrKtLpBjqTL3+TQRyXIfZd4j
         CLDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571922; x=1799176722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=br3ZXOdkXsxdT7oIQLqFAd2EhN42U9lvQsT6jQV4q6zoraVGaKk1HjJ4MXn/tZ6pDN
         QxTCqrhPUa/DJ2kZbFOUhHS4DvU/tliqayKnfoB1zFQpHaNUOq1i1Z/YSiNcCM332EJs
         JgeAeqjODveJ9D+y2o1G86l6KOfSs2d4vdlrYIIi3sHPtXyjsZndnB/zikdDbWznTevR
         +fplDEQHlQ8l+1IIsZCFq4abVl/p+WrfUB8v6ZaA2kEfEXHfsGQFXqMeSxUeNMAgHVWO
         am/rvX0zMzUalnCqMLFEdgmd62sGosSPhURoryPZrI5k/kRvrfeq2sfToUFFWMhSeYMB
         swIg==
X-Forwarded-Encrypted: i=1; AL+hErF3pPjIvYCe/+e72rDo56ocTEkeDTKL0Wk9nOA6/Rjw2+9FjNtTjuC2iDJXpePGAIOuCn4jUyFKgkn8@vger.kernel.org
X-Gm-Message-State: AB4q+uFfP8jvOaNaff8dVp6RKb0SNMXot9AhXFuslKfDiMuL4igQ3dfO
	EnWj/Q+fvF3eeiTGlduvY/V5KrK8jizL5qQ7ZhACbw1BpOyv//7xM+9nKCDwKBDZ2/MHSKon5KK
	DU7Cym5jOG2s8IuYJV+AEN+4ShF3SoYmXBbrdG6LW
X-Gm-Gg: AZFdTZdgZdvIBDE1ZPZ2nF0SAyZiggiLCztKIQQphbFTkWihQnrb4qQqhe35+ycbJNj
	KAwjCe8hDp1hBjQUPPYhP2JQfVhdtaoo4D+7Jee9dO/syMKEKSBIDWENMYXF2S74qbVqPpOXk+D
	ROilRIGXeikmHcOELU25cwrl3rRWwRp/fmDZ528xhzTsb9am9Ihc1FrpsLgnC1pQCqRYl1CeceX
	kCxjceaDODKjw/dz/CbE2SAWOtQyC+OBWHfHh7x/aHvhWV6IVT2WhZ6D4ciqMsHBUeFTFLZf5K4
	5VnEVAfD4nu41+z20VAwYrDSAC+B0gz7Nd1QLlXDhk++GA64wdRKrzm97/pALMKPC0iFLdRItsq
	LeLdAZQ+7lqcMnKZsG/B0CkihgxyyZQaZfB4DKfodvyqSn3RqZ4vdRvRzvYvOYpWpds0bJ9tZfc
	dkMRsOY/AX7I9RlKKIPJveJtojvwd2iI9FG0fLNlblPPSyxC/Ww4nLK9JmZAmmC73MJx5oHu1Ik
	a8k/ckhtg==
X-Received: by 2002:a05:6870:2f08:b0:50a:8d1f:5085 with SMTP id
 586e51a60fabf-51a789d7c14mr20135653fac.60.1798571921352; Tue, 29 Dec 2026
 11:18:41 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229183032.1900725-2-rathodpriyank@google.com>
In-Reply-To: <20261229183032.1900725-2-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 14:18:27 -0500
X-Gm-Features: Aa3M54r79knyTDTL7vA-X4XueyQ4n7WV15-8rgb3o_2bpxx_VAMc4A-ia5UA5Nk
Message-ID: <CAHYDg1TZYqodK3iw8bJwcRM-wcgByizZKe86xnuQUOMNOHxRRg@mail.gmail.com>
Subject: Re: [PATCH rdma-next] RDMA/irdma: Synchronize shared DPC tasklet with
 AEQ setup and teardown
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	Shiraz Saleem <shiraz.saleem@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
