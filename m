Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663831;
	b=D8kFfhuqfrw7S+B8iHvkvCQoJne3yFSJvz+PxGCZbSKXeKJ5tEmLVw+cBtaNXOoMf3bZ
	 GyhXeJ+g7B8D0lx3R4EDrt1ZUGZQo4Ki6SPGRDUyJ2UoOEIZ+ICfSFpGkqQbcPbFt3z0j
	 1QrsTVrS8TU2IunuNuccTEIYMH4pij+jk1TBV8reVnL2Ze34jImKrEgBNeWwNcWer/1Sz
	 2SVvKkNCkhRDIHj38MUf88/vpugCU62Y/rok0yk7il/EIy9N2qVYzAH7yVXaGYN3uMLjQ
	 fSNwz6Vfqv/+Lr3vopMpgnfHEiLvsA3mIJd192cncStQzIvK3/Lm1Jr8s2NJwZoX4RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=YVN+oDn9hesoc9aqw64eQn9rywhtgj7JNGuKKrHfdXwiGNQJH2B5FfZUnvxtXG1CaZle
	 b0kMOjsqcJmByJfWY87A2W/STsc4xUvsHRhKCuARvsW4hwLCPwghw9E3qXJr6zVa2vKTl
	 K/ntHPfbzuXTCLYXPnxhw2ccL3mLWw04wBktuVW29oYRxB3HCIfqtvhs9oGbGjT8E33co
	 VABHmRmXgjSXel7kRikIXNhlhv0EI7fPmJf9Wr5aamx7aen3fcOPlXxClTgQqTBq2w+RN
	 /S+wfpbKMFp4CQFL334w+67oIy0G/jdJaRbJq3lJm6nvQis317zAORgCdf76B61V2og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qFz/4w6G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD35D606A321
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 17:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD35D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qFz/4w6G
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-499f20c7054so1705513fac.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 09:17:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663830; cv=none;
        d=google.com; s=arc-20260327;
        b=CVdOU18DZPH1F2DidTYHMlVI88nq1p29d5Oww7JFROMzY392iuenfdPi2OFpilHRbF
         CItHZb9HFxPADNSXoTht7T/AbN10McTZYds+SbPBmbdk5eu23XKt+3nzMnNPFRAUapn6
         jwfe4ky7K52U6CbSBxu3qj4xR6amYG2Lm+rgDnKax657y6uoH/r4khr+VLJ5Llap9q0q
         7uu0xDXM86PxQEQ3FCKrVTo0YycUNI6fpocRUsXfs1ABRbsylYolVKiYeQwZC9+ZaqI9
         f/T2WyezyqYizWXl7xt6YCIuYXsxgqVyJxunqstZK5HxC+aFY1NMSAOGvZWsZv+DFH+0
         LMUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=wt/P+XxvpAjQektONcwMUuec8mJLGyKfm77WDVbhjkc=;
        b=eigAqugCVHH6gS6XncvIYy/m/tJ/I+eN4KkuUbc7pju6vlgo719bO9lFMGZyCyM9fm
         JDFAyI7KgfAffF2xwjChegtGT33+foUhUgoLYbuWyO28ZxmAzL69PC61aK5KLhQlcvHV
         YcQ3cPeKexCJYmgpqjeLh0wEbCmuG97Csggt+GxpE3DTL6pjAgCfAGiELqgdhHvRM6dX
         /h38uxBWv9BLb9VjI9xdvI10M7xl4DoyBykAXb57JbUjHb1eZzw9hb1VmoevzDElehKT
         mYT2zTUJ9PiOrz1umxGAiJp1as2m7U4XvOL2ybND0tLY5GE6Vc+BVtotD3Hh/iQQHGzh
         5sUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796663830; x=1797268630; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=qFz/4w6GWe7HUp0XwOEjM2G1dtMm8eZ2LdceEyRh+Nh0uTPVtsrc7+6tlR+tEZ5y2a
         Qyi1bhSCYvDAwFHcHTiPGKmWIXhI6zFz//PNHnzRMOzcQ70w9wiIGr4dxL2upeCXKf3q
         MmDPMMoiC5RKY8JzN1NpL9F9cAA+Fd71nvo3SX59TYxe4y0jdSxeMfonjNvVc60Z1hCT
         vfh4jdQzuHaVXvNSyC56JJpzHIg4IN/ZKJ9i06O11xa/dAY5WqnoUbzEjPJM3QmyqfcD
         hjojJteDJndlvtmcktkzGcu8HZpyiyD37FrDfMrv2kbku6dWn0eyp/i5WO1fPNLq8bAo
         dfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663830; x=1797268630;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=PWMyKxno5u6EC315RYHiS4HrbIU8njWrnnbBUTOLgtsTE3L2eD4jxbkWuwAv5PQrzt
         KZToYqwP3/hY86NuquoTstrQkjjrGCCk9kKgYFxp5hXGH4S0awiYK35oMrTXj6Ovovyx
         cPVwAG3Xs3lLofHtuDbZAo/vA7YQu+sRFfh39n1hEkMT6/jCi9/34XYEmHWAuUJjSj3c
         O4/PfkCUHfwYAWAsgiFkIK3KXGnnqvLAFSBekAkMtRsYJa+D+bnI1X9NmLWy+kIB5P6/
         FKGMgNAJWSVXu80jZik/ie7PMYwWt/5dX5mYkNJkSuvU8IStmGwr+8h5/4LxJPrWf7c3
         aChQ==
X-Forwarded-Encrypted: i=1; AL+hErHo364LW7aJ58Vmr6Q9VU39p2QzPSVJgFvqlsykA343LHxfbQrKy8FckEDGy+MTGydBfsHF2ruTSFDg@vger.kernel.org
X-Gm-Message-State: AB4q+uHY44bVKjRfOlrRhEa0tpuUzMtfqlArdWuE+pb469rWxuHuIu4v
	edhpwqq8nzqPRB9yR9QOM1IPgx6vib7aE8XmS/xkLH5rOndSrYvuHOgwl8GNrgp+8Q2GVykLeAP
	Bm4eJBhwugg20QViqmct2kYZvZrEO+OnACJ6TM1dE
X-Gm-Gg: AZFdTZcUf+hqW7Jq8je50b2Y/gCB6CuljyASvaSYi/f9HCLHM49/DijYbWvTHpVCMKE
	VLBd837Xmiln3mLK7z9Z2knwSXtPnFpRx3bX/zYUKOaD4x4UnCumZbrrYrs4CBaOjxFF1FDM+Uo
	GVmKK0PXNTgMRPE0JmosyE/+SevfAIkqc9/FgFxfgPiqwpNiCuQEaZG/J6DjbzBMdHf/xkE2OO2
	ePbSe+60A88QMd5Vw1uMqgfS9vGtF1ag7rzDnEZTFb3YEeHufUqckVqFf+t+lVyOlnJHvYah9Yx
	9Euy3X4MJDQc2OdExGXsXt7zh/m0i6ZzrQDoxiaVhgRlDDNVX75hduvgV7Kp5ZfOJ4zHU6jtkU9
	bDNt7GW+Z0+h8wzFq+2Qc73b9/SosH5xg6+9eH50j8AVHNkThWGg3GOfHliqY/GXVGdr4YyADIk
	o+uV7d5UHvTX9FGFQrMTWTWngIqi8=
X-Received: by 2002:a05:6870:5d8a:b0:4b6:d9cb:d260 with SMTP id
 586e51a60fabf-4e3d7dba12fmr8949342fac.56.1796663829378; Mon, 07 Dec 2026
 09:17:09 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-10-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-10-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:16:57 -0500
X-Gm-Features: Aa3M54p29XPI5uX-iy2dOkekhq9Q-3FrO7MysHTfnrqjjlKgnEyiv-UDT_UfsMY
Message-ID: <CAHYDg1RQuVnXy+UwsqT6fqk8fctT=K2DnZpYqF3cfyqy85=m-g@mail.gmail.com>
Subject: Re: [PATCH 09/10] RDMA/irdma: Clear pbl_allocated after freeing PBLE
 on registration error
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Sindhu Devale <sindhu.devale@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
