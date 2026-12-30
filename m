Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642889;
	b=lwf5YVHKK2cUyeMTeRPytRi6ivTXmKZVM1aRaVSO/ID39tRAnEFQloRxRTjgAp2xQ2l1
	 TJYITqs+cJJPf+x46JQMgR3vRlqfU//V7p4yRWna3JAxgU/fMZ3uRdBgOsuOR9dKIebUW
	 aU3nfAhfippvamZUViTzwKsAFTAepRZPQycvIImgNcsNVTLHbWkzYBK8uVWkd0MxrZpc8
	 kix8QOIAcIWKf8Ktm3xmSWDRmzRR3VNDFhtwwWebgj1ZO2+BAPRovibJSA+vvma7CmPKS
	 fMR8UWecFCA3gJO1t1WLS8inHHqFhPJ9rAMkSUOtva4hp2PGkKSRoFAiKBg6MM0hN1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A0DF/vpSNAxOZa3ISB8TsZ+3PA0CNSyhs3QQYQRVGIw=;
	b=fXrxX9dbCWiQdyQ6zLIQtTrzSj0/y+mHtEFhGhgTGroWFrNRa0ZK0AgUC2QzIisJZ2WV
	 wv98E85u/84YGpaklk8DIk1rEn3TqhV8vMKH/LmvNFhkq7atXzcPskzF7aAfmusRZP1qp
	 4rYP8k8z3DMluAIdpKM3hmmKA3vzLYelf9s7NEybfi26Pwidd3RXUF0zp6Ii/ktVIv5KG
	 dYQfWCiXAqkY6WsNagarRyBxnvHNhsLIHQXn5MSqiVZxHvrLoYlCqUTdpfjhzOX6K9QGd
	 M3/ytHVfSXBpGSGSYUFny532hTJgFW+q1HycBNb5m61/fV4dGd/frgFfgtvMUzeZBlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbq4yZeW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C196606A683
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C196606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbq4yZeW
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-483d290f398so3454544fac.2
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 07:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798642888; cv=none;
        d=google.com; s=arc-20260327;
        b=p5Zn+A5nGUvpiLcdEXP1QD+2uG0Ef/BXFa5uAr/u3+3gALPaz/SXwwZRn7uspNSYhh
         I2PgxOMuqkUk9sAfB1hCq+hgAmUWjkB1YAj/Xk08ta8xEdi8T/PwIZx2AEtG3VeZQTqZ
         C6mT771kcRDeeR9kvo1ki++g0ABds4O9b6DP4WW/6pF6p4AMtxh+YmHWx8G1yuCczADZ
         Aw6JrCICIbdSUn1xCx61xoMwF7VZJEM2ZRBW5rhqfsUZ3OC3gA8JEabh9MlszvLgdwxM
         5JYvQ3OcVjpujBKLx4g7ydcMH6f2KcicmTWZeg+K9WY0nSpP5OOl0mLsXAzx0hf/JG2u
         mRAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A0DF/vpSNAxOZa3ISB8TsZ+3PA0CNSyhs3QQYQRVGIw=;
        fh=ePQkgIK1pHCI39b3UoHpDjBY/Bfuh6Qza5+NnfkDWQ8=;
        b=c2ndB/d1sViNL8rEk9xU64hqCPdFZWSJDh3dfRAK6JApzIEir0JQGD2IWCXUSb3pov
         58f/UmrlDouF6WTNeLBQwpw9rpSLYVzIBba11eqemIwrOJLdaGCrvzqZrPoa+V8LoVpC
         PzOSnTLgvezPkvUFi/G+j4sfvJv3H7pGW9Dp+oGgI9GxxHFEZ5We7FU2zgBY10WZjUbq
         8APQmz0NkA617NwHpzd9JBmZMxcNQk3X6i2REfKddc6DC1Exuiz5DQhekZoWY3d4k6az
         DgCCCFMqQpsWoVfc6wXIZZnD5b+7h1K6Lc7EM15hWEloZtu4LjeCHKZxZ3xzQKRKNlyd
         2zlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798642888; x=1799247688; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0DF/vpSNAxOZa3ISB8TsZ+3PA0CNSyhs3QQYQRVGIw=;
        b=lbq4yZeWzB5LQO2VXxz/lOPSxjzurq5cLAgNxcM0qk/oWTPCmbBFArlsmJpBSoffHI
         9QRrLhypYUM8C2bsg6O6nVCZU8TEsyuAwtC7GDHJ7rJaTTsg54eu+dKgAgevHlSP96D4
         9bFfYJgo7yL0j08/lh50wCW0M0am62fUUBUamaMq8iQuQhxUVJ7rAYnvfqeZKYRhWpif
         B6r+N1J2tIbUpI1l/oP91baaL/DA2zQWmAxBhf/5fITr9zXPPAmvXs+dyzCv1qOQH1Yj
         XeTRHvNJoZyVx3XGLQYP4MSi6ggnKO0981GLlrz5+QuvzVEMNm4t7HS+rCKnjUNzDQcP
         3D/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642888; x=1799247688;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A0DF/vpSNAxOZa3ISB8TsZ+3PA0CNSyhs3QQYQRVGIw=;
        b=htNw7YX0xf8H1CY8L/gf7DukNWrh10o+PXoqByGAsoivD0wNec1tlmr5VYTDm5l6qN
         ogSlcNwqXfgb6Tj9RQe6REJ3IDERcNprXqMUClvENSpkyIVUz/w9cnhieN+BrFGInLvY
         Mnd88VJdpkZqy6CpZtvXUJcJaHRzX1TaM2/rx0g2kfFc2jmuuALZhT/Cw+v5E7s/N3vS
         hovkrZIkqol8Ux2kvQZODvLAf9hd1rLJmx6WZ2k4G+p9zeEcYu4tBIi4KzQUazCTnpzi
         C8zSFJNyKS8eX03bbc+8Go3hwXvuhAtqZqZW1fmW5uBzh9Lk8zNRjEMO/qCaEKb2ERU4
         7S7A==
X-Forwarded-Encrypted: i=1; AL+hErHcXsdSXZIwX1Z3oQH52ouXS/uX6R39monPkgcJXbgcQkQn5Zqjqz9c3iYqHx5Kj8LdKJdHxxmi9asX@vger.kernel.org
X-Gm-Message-State: AB4q+uGQiqypk0dzm/WVBiBeEUvvKUkI9pNtbCaaPVijrHsy7HM4Kh5c
	3LQJxKijJym/qHSW9L3IhK78df5vT/NQLRuxiG+PqRSG8wx7KTmcm19upcI87hQ4qgJp370Cqug
	abhgTUDBR3Y/iTvqKeKEljo2RPgPEyA50nMRT7esx
X-Gm-Gg: AZFdTZd0l0NVqUagVjz8T6pRDidLl1oCOlnK+DLrchE+T9FTQNWizWOjDT3/31dG3vm
	SzdryfJOrye+PEu3uY28SZgULitjsxGsmmS7bC+vPN9JWzDpYf50jwXoLn8fGa3KZkR0JM8yUgi
	lSF5Co29Hb50dCtrs8g52AkdXdHwXqwVJy2+rWuLlLUUNRwHbJs/T5ogtn1j4YF+A10HbiCMk/g
	2I1CWYKOjptMHHkY36UEzllE2mZMD0ArXLK95kTYrJIXnXE24FhAm/itJtGZmP3Bz0fe4zGXWPI
	KYgqkR2q05Mn3LXafvGJMjdp1xenWhFtgIdCVMUpdJI14naFeYmnj2xt80Ke7tv0gA48m6VlezP
	YTlIaEAQrNw2VxDJ2gW0dXdNWq3SKCKqpdal8Oy1Klk7F8QHTzDvMb845BpL4Xwvu60mtDzMhYp
	9fGW7dmn8a3/lo+zM2NgSjturJ85GVzJGP1Ysc9RznZA0nItdBMJYdAiuVPg==
X-Received: by 2002:a05:6871:cfc9:20b0:522:8069:ef33 with SMTP id
 586e51a60fabf-5228069f29bmr11180308fac.20.1798642887310; Wed, 30 Dec 2026
 07:01:27 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229170456.303187-1-jmoroni@google.com> <20261230133015.GL20225@unreal>
In-Reply-To: <20261230133015.GL20225@unreal>
From: Jacob Moroni <jmoroni@google.com>
Date: Wed, 30 Dec 2026 10:01:14 -0500
X-Gm-Features: Aa3M54omN-6dXipFY8mgt4Ir6T95WwLIsj32KN717VbI1hbKONlwhi2fhushiqw
Message-ID: <CAHYDg1QbmEfZfoQd9h5X-Vv3hze6V6c5r3zHOm5AuoE=4a=dkQ@mail.gmail.com>
Subject: Re: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
To: Leon Romanovsky <leon@kernel.org>
Cc: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Okay. I'll send changes to set them for the LAN drivers first, then a
separate patch to remove the existing dma_set_max_seg_size()
from IRDMA.

Thanks,
Jake
