Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315798;
	b=aWKuDkpOO3aRXOt7qCqvxBZAYj0wbKfVKG878Wz0x9ciiudKWHpl/3FbWz7FsQ/ffOhw
	 +hT2DqNRtcNm8tOdQKgJac7WCEQLF/QvVN/TR8k4LNmKJ68ewg6TgY1oZzPlpG7Y3IiKq
	 cDLuaqEL6d6ChudCsCpwFpTIrq/1ebFB+/6e1iA2h33Rgd0HsEjprYja2HPG91AteZ8cB
	 zuZfAkJhsRBLPoGxy5EZUN4GS0WUqtzJxjQq5cPHsMu0OWe06XoAtEutWTwi6HZrIScOe
	 KFNH4eNezf6kiUeDkY5q21XSt5bWv/dBrnyvD6N1HG7V7SGV+V5Bq1qwdqnKQgUgKSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=fltsX82myqgfpNfpIjeeOgqlbghXPlaf9AW9hGzU9XUTCCgjps3xoKzYa1BAP2rq7ZQd
	 d6U8Gqa7cyySi6FMdDvbgEFkABN7ZaS9wtirnjI8rkZsr1xW3FcR35J6PEaSnsa40bTDu
	 75whSiAaJ+NqQ6CS8hxlA72JMqiWrhgO3SX2DPUsEOqd9g6CPe9zya5sShqmAAudiRYJI
	 sK7NQA7zceL7pNfkEbps8c7hH5Gkn7ubDunXEx3tI9qVsoQGejWI55K6+YDLk/JzV95+z
	 7iVa28n2BT5uY68a2dVbIAHV7OTPxmwMdxyHzvB0z94JeCVeFzrZj/zlvHOh0qFtUug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=az79lxwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22CC606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 16:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=az79lxwc
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86288992de5so760265a34.1
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 08:36:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315796; cv=none;
        d=google.com; s=arc-20260327;
        b=gkBlYLl4D7COA/QqIkm36Jl4wub/GJnhvXmb9Afcz6RRpItCuGFjkKwzMd+chUZq4p
         f8jxD44AA9fWpQjbwOy5/pBisFMqjnX3gbQQ4WeVavpeURUsrdoEql3Vg0ukFLSSpMjQ
         7tnvKlhP2toPql3JVJlAFwgLnEx12N7MmAutu6tuRzyn/rowc4ssRrZryWZiX+DxFb0P
         2YfP1w5TgFunNkg9EAbj2fzpwssiPBCdPV2dI7fxo0rffKPDJ46/BbVVF/J/JV6B2WXM
         raighNRZM4PVsluJjaAZ/3Kj/PElqV+3hBoqF192PtiDgFZ6PvT3HPZqeddVfs7qS3Vv
         KoQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=11+RcJFebw0SWI1BWbXNzlN2UkGLr6Ld6vSddOYkbP4=;
        b=RY4tPOo9ubnJ4dIJi+4IZoAZ91wSSYdJFNwFx416WU/GzfbOvBz606+8kV4sh8Lbat
         yzgtj8vhustrvEzgtybMYHjDzCq+BF+uMhu1xTnV8J+LSo3mg6lXSguwULSesB2xsEro
         q6CVoVljovbQnfhlaZBN2PWLA2xIXw4gQ4mPCXglwbjdccTybFui0tSYVW4haqShXlwN
         kFjHPh/DnYCDo1mamyNPazZkWmtI1p21FJtMbhTOx6oi46PxhOQKvxN77HwyPqJtfawT
         SuQTlwKre7CQd4b5A+cpQATfDx+ie/eXJVCbDtEidD2xxoW0MWrpOn15IL2pkicAZE0a
         zehw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315796; x=1796920596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=az79lxwcYAURsl/iKs29azMQnWPPM1v5y3tHZYnOWItKW/8mIC88tXPeqP3MSvh5yA
         5j8XKji0bT31vyDewxwbLvA+xOyb0dfQSIK0zWm6KF7T1LivFdHzlzQB/FCY94uE6Z1Y
         vYgAnT9lTiTl5ZG5d2F7jpdKayxCONkQnf/lGN/+AYUSceWK217RZT70+J0yMsEyEVKR
         Ln6SDJyWQu0SIMeIWSrmJ8e8p6JRyPUFsC+1q1W8McXc0FOSekURrohnkxmJobITQXVW
         neW7c2rgOZa+KNonZ05rkqUv219F4cKWmYzsYMXTipTXFBkZyH4bCRNlQGUn1R9O4+MV
         OGEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315796; x=1796920596;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=XJtaAVIFFd5fH2vg2W+wA/YT4vKvY7ARpwo+/mcrTfIl0sNFCHDjcorMj9GVKrsPVK
         Hj86TY9K0IKVF9ssRTcVIAuppRAjakboJUJpyXFh/kvtm6nyvEmrNx/YU3u1slAy2ma6
         9NBdq0NK1i6y57bmUN2OFsGwhdULyq3l6SznxA2dUG4c9iy2c/zUgVlAkXf1BstXDQw/
         QUlGIInYYuTI6Bp+OleuSq57Mr7S2x92OBtbOLYWQjV8rLmdrS/d4Pk2N+Z7MeU8w8a6
         m65fbcCH8kO3UvX2aWntBMN24C9SwGcFx6+QaN1x4Q4aWsytLZvQosrQRs1kFvvAIFnt
         SBWg==
X-Gm-Message-State: APuU4Z8kRf5yyrkHzBoVeL2oBbUkVajGjO/eO4f9XyFxnG2BVM6eQ/+M
	K7MhlPIpyHPZJPMae/ZaPh9ZKx7kejUtiDxjoHbiabshdZUu0y4TV7H5UO8+QCfCNxFR9NAFvcf
	c+M2DZ3/GPCE8ugBhLWM3QlsmQF9Tp2mb4Nnuq6dm
X-Gm-Gg: AZFdTZe4kBVkt/DZhl/YlMS0C7qNrLgt+aDWpiQoH9STsP9mYrKXSlR+GKnbIF0EqHZ
	/1seLNTsv3i3udBWX/YLlnY6B2/XNwWFmzoyV8DvEOSDTBOIaQaBHzXgsnzL1FJ4TZZ8ArLM3hB
	ub+P2ie3yE+njTUdQLxcpuImGWGfDObOtldrya+2Gzk9Lct/poiQGKlOFLWKHOqV4giDtGbtbFi
	Tr4o+sBTlmHm3HJ7h2LmCVLwRXXYxeNwlNcrtJj/VNx2KjIlPQSqcFm1SjmCDtmPiL/UtHuRCk7
	IHkiPsv+cl7RkvFtAfnr8icGgpDv8UvlqyNihunc5VkJUDlhRScnaKuuPabzZ9yTHxgRSE/Uvxd
	vqQgGxcyPzwCnSGfgq6XTftKOBkEzYXbmNAf2JrD0OIjvJd6VxaGGrAtJ3XDXQXYIldDQu7jHg7
	m9SEYGCTVy7Nm8j68DCLt+5wfH+gMm/kKW3Q==
X-Received: by 2002:a05:6830:4c0c:b0:862:a5be:a6a4 with SMTP id
 46e09a7af769-863ec0d6031mr2229295a34.13.1796315796122; Thu, 03 Dec 2026
 08:36:36 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
In-Reply-To: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 3 Dec 2026 11:36:24 -0500
X-Gm-Features: Aa3M54ouDy5vaRDy4i0d1-D3o-ceXMBIqt__LSOCBNOeLPaKogSvevPl_UyzC_s
Message-ID: <CAHYDg1ThJ56J2HyZjFLtV+hh+MBhO4zs_q10+6MJa_6UkSugPA@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/irdma: do not acquire zero-reference listeners
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: linux-rdma@vger.kernel.org, 
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
