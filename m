Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076754;
	b=t+mh1ssJUO7f4c5hJEHvStwPezh+42BGtabzPCYHZL130a6yvQPLXldNkIwRGxXJu7HY
	 mHGLMBVWOIz02tYgb70q6DSBRv2bdj0x+J/nzMOUMLKV6EI2o4aV2aHYsnzjnFf4r2S2L
	 O9dAJhvsSGgR5PVKPkX3T4L96yVsHnRCd0hW+L7TQVkKFOZWVPjpvlGwviyyN8M3DCldg
	 JHIUwnhW31U0rxlYOReXJ7MlEPjne3hSrJbS8m1AUHYc13ajbv9+zFAY4mrA6sP0NQt12
	 BJy6gWmi5JFVour7mjxJbhmZ5mkaGqSd1UauVJSvY3Z8kFvqBL+Q8WbQPsOf7EiJxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMbbooXOGO2RQkHSuysFcMDqAufpFFzsfGb0nypR/gg=;
	b=CNjtgCl8YMBssMnOvGq6FvjSWN5WnDkERtO615w+DRSCihf+/leemj7taCGd/I0TGuTl
	 unRrEFMyRmZoCre4Cbs6eN+7Im8PxruVLdw81gralLRjHU+kElpLfmcPuR6kzf7hKnk6h
	 GT9YkutwvhVcGhCIuILHofpqM+LYeiF3d3AyXwY12oZEXhXHeh7u4V3O1V3Mm3V/Z0x7U
	 78cHiXhtFMs0adTXKYPUyD+jqGaD6m0NGEXoLrJYxw2FhoYYIcVJq6BcsLzlGKaaaRkgm
	 cWZ6Wk89TTYfXPjQVZxHYWO0ZRn/v2NR4eLROw9Jh98sTqzSULUMAzbYzfEJJfxnRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ai9lHkT8;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDCB606A337
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 22:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDCB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ai9lHkT8
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5365d26ccbdso118720881cf.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 14:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796076753; x=1796681553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMbbooXOGO2RQkHSuysFcMDqAufpFFzsfGb0nypR/gg=;
        b=Ai9lHkT86QsE3GOyQtt4NjBpTiJJPc80i8bj5pzAqNDoesamZ8Ky3FbWKhtdaFU+K9
         WKV5OLNxGCigjd40PfXQOiPe7UBCtZPSwLnY01ickfzv275JwyXIrh6RUJI4BKHNScO7
         HXV4PTpJQlWwrdn7AIujYJWx7zaYC1BK/h+tffRg0LS0qb1HB/V5rrbBDZHnFVv7cnPJ
         dNV4jZ5DIKuAzXEH8b4oToniAbPdY/CQz9ZqT/gxaquG7BBrEFoBR2DQuSs0c/C/ipuH
         Q7nKeMb6RIR2r7qHp1EjLoTWoPpTXC+npuD5XAcgEXgox5ynptq6R6Nvg1Rp++g9C16c
         ePEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076753; x=1796681553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMbbooXOGO2RQkHSuysFcMDqAufpFFzsfGb0nypR/gg=;
        b=yXcaTIms1CdmsIlaQvvgnljVV3vZv8Oiyam0h1xHO/km1Ey/krjC0Ng+QX3mpTA0CV
         CNZkSXU5/Tw8RzFxMm6LgxvB/Pk2kl6dEZhgwsL49ugncDPP9FzfWasfud2+yn5VXSvd
         Lcujmw5br4VLEdIVNweqPiVx8QImwFmdWvqQicWv7PtXg7+C7l8Hm7KnsGeURqH8CCzj
         ++5iiMg/0a94MVACTvtRmC6eoN+FEfzyJ1bZejgWJz0yCdopic+HXTufDrBzxgaOdWY1
         FBNQLnCGZRVIAZD4fVEZ/gDIGYdVcmVhmdUbkQ02BQka4DAkwtxnh4+1xnyxKOgrRhQ5
         MYwg==
X-Forwarded-Encrypted: i=1; AL+hErHF1ICJcsqDcoY02/AP0AZ2f0SlfmbukF2rcVLoBaaB1kSx3/Lkcub/jj/T7lYWn92q1ZkOQkIls+Xh@vger.kernel.org
X-Gm-Message-State: APuU4Z9pGJQGDqDiBgrP0+w03sjLr2PfcFOtWDgiiZ1sSEBJ1lyLTPm3
	yeEnalMb2+YmCwDEOvUdZb0WACwMgckd+EoNIE8IjAjlHv1F87qkUDyJZL3wbpNVPW0=
X-Gm-Gg: AZFdTZe/rDLroUHrefzj+jOtEjaLjJJlYqiUSsQqkM6YP+nQJ7nACGg+Z/GyAiyVVQ6
	qNwS2aBYPRJFM3QSlPfdVg1bkjmirUmAGl/xzOWh/t2HImKhxbPI+c+tnU58ffheBI3ugYHxsYl
	DjlJFcb/04KL4p7od7M2AR09a9buUY+gXhXoBo4DGvm8sWFFe42/Hzjb2N8fbEF5wQs3+Ai8K1W
	ZkapVzDyDnMdAvNoFc0LhdyPaQJBi/cr+hRUW3QOeBTcAgTZiUonTZrcqw5XGqNLUQaAmh5D5Kr
	b+7Fi2jyes2nnbTZipqYybqKC/8stVGeoThwGP1vW/Vpu69/oZzc987FhP4/6n+HlQQVFes3xK5
	mGOMPc1kfhoHDIJmoVhmJvwLd6Lgr+pvWRA/PpA/xxozksMybf6Wu+Y3nuNyeHzAVlANDn1YiK0
	Oy4+SpIUpx0K3L3vCw42kB3lYBs90EuX5u2x5MS7A9Z0z1iATwJcVmeGQ/R5lXDTb0Lt6X3qyrN
	ALiVpLu9bsZ3UjeB7BdHwd8U/xdqhutEGClInWmB9tOiCgQzq8OFbzrpPJwxkJK7vZ0DnX+WOpQ
	jv27ORQCfwzfv1ZQKg5KZlPjPaOoIzyb9pZu/3ltlEcpBLU/JOcRKt4DNzReK5fHFevH/LbC3lA
	yfw==
X-Received: by 2002:ac8:598f:0:b0:536:620e:90f7 with SMTP id d75a77b69052e-55d76a2027amr643525751cf.39.1796076752687;
        Mon, 30 Nov 2026 14:12:32 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:7452:97b9:f50c:483])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc7a6700csm118888831cf.7.2026.11.30.14.12.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 14:12:32 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Mon, 30 Nov 2026 17:12:31 -0500
Message-ID: <20261130221231.76622-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <920a6176-c633-4e10-97aa-cde8103e94b5@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev> <20261129001904.79077-1-bugs@stellman-greene.com> <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev> <20261129135306.80838-1-bugs@stellman-greene.com> <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev> <20261130041003.16909-1-bugs@stellman-greene.com> <920a6176-c633-4e10-97aa-cde8103e94b5@linux.dev>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Nov 29, 2026 at 08:57:43PM -0800, Zhu Yanjun wrote:
> In rxe, mr_page_size() always returns PAGE_SIZE and never changes.

I ran it to check, this time with no page-size hook. In one arm64 QEMU
guest on mainline 7.4-rc5 with 64 KiB pages and KASAN, I connected the
NVMe/RDMA host to an nvmet-rdma target over rxe. The only test change
was a pr_info in rxe_map_mr_sg(), and during direct I/O it logged
mr_page_size=4096 and PAGE_SIZE=65536.

With a 512-byte-sector namespace and eight scattered iovecs, reading
the data back failed at the first byte of the second iovec in each of
three ten-round runs. With this patch applied, all ten rounds passed
in each of three runs, and going back to the unpatched module brought
the same failure back. Aligned 4 KiB I/O passed with both.

So on this path the MR page size isn't PAGE_SIZE, and without this
patch the data read back is wrong.

> If you intend to support different page_size values in rxe, patches
> implementing that feature would be very welcome.
>
> From my perspective, however, the current patch does not yet actually
> deliver that capability.

The patch isn't trying to add support for another page size.
rxe_map_mr_sg() already accepts the 4 KiB MR pages nvme-rdma asks for
on this kernel, as the log above shows, and the patch fixes the copy
for that case.

I can send you the test program, setup scripts and logs off-list if
you'd like to run it.

Andrew
